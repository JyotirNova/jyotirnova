
use open_ephemeris::dispatch;
use open_ephemeris::value::Value;

fn main() -> Result<(), Box<dyn std::error::Error>> {
    println!("JyotirNova - Ephemeris Validation");
    println!("Test Case 001");
    println!("Birth: 25 January 1991, 01:30 AM IST");
    println!("Location: Hyderabad, India");
    println!("UTC: 24 January 1991, 20:00");
    println!("-----------------------------------");

    let jd_result = dispatch::call(
        "julday",
        &[
            Value::Num(1991.0),
            Value::Num(1.0),
            Value::Num(24.0),
            Value::Num(20.0),
            Value::Int(1),
        ],
    )?;

    let jd = jd_result
        .as_f64()
        .ok_or("Could not obtain Julian Day")?;

    println!("Julian Day: {:.8}", jd);

    dispatch::call(
        "set_sid_mode",
        &[
            Value::Int(1),
            Value::Num(0.0),
            Value::Num(0.0),
        ],
    )?;

    let ayanamsa =
        dispatch::call("get_ayanamsa_ut", &[Value::Num(jd)])?;

    println!("Lahiri Ayanamsa: {:?}", ayanamsa);
    println!("-----------------------------------");

    let flags = 65536 + 256;

    let planets = [
        (0, "Sun"),
        (1, "Moon"),
        (2, "Mercury"),
        (3, "Venus"),
        (4, "Mars"),
        (5, "Jupiter"),
        (6, "Saturn"),
        (7, "Uranus"),
        (8, "Neptune"),
        (9, "Pluto"),
        (10, "Mean Rahu"),
        (11, "True Rahu"),
    ];

    println!("Sidereal planetary positions");

    let mut mean_rahu = 0.0;
    let mut true_rahu = 0.0;

    for (planet_id, name) in planets {
        let result = dispatch::call(
            "calc_ut",
            &[
                Value::Num(jd),
                Value::Int(planet_id),
                Value::Int(flags),
            ],
        )?;

        if planet_id == 10 || planet_id == 11 {
            if let Some(data) = result.get("data") {
                if let Some(values) = data.as_list() {
                    if let Some(longitude) = values.first() {
                        if let Some(value) = longitude.as_f64() {
                            if planet_id == 10 {
                                mean_rahu = value;
                            } else {
                                true_rahu = value;
                            }
                        }
                    }
                }
            }
        }

        println!("{}: {:?}", name, result);
    }

    let mean_ketu = (mean_rahu + 180.0) % 360.0;
    let true_ketu = (true_rahu + 180.0) % 360.0;

    println!("-----------------------------------");
    println!("Calculated lunar nodes");

    println!("Mean Rahu: {:.8}", mean_rahu);
    println!("Mean Ketu: {:.8}", mean_ketu);
    println!("True Rahu: {:.8}", true_rahu);
    println!("True Ketu: {:.8}", true_ketu);

    println!("-----------------------------------");
    println!("Ketu validation completed.");

    Ok(())
}
