
use open_ephemeris::dispatch;
use open_ephemeris::value::Value;

fn main() -> Result<(), Box<dyn std::error::Error>> {
    println!("JyotirNova - Ephemeris Validation");
    println!("Test Case 001");
    println!("Birth: 25 January 1991, 01:30 AM IST");
    println!("Location: Hyderabad, India");
    println!("UTC: 24 January 1991, 20:00");
    println!("-----------------------------------");

    // Julian Day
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

    // Lahiri ayanamsa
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

    // Planetary positions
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

    println!("-----------------------------------");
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
                    if let Some(value) = values.first()
                        .and_then(|v| v.as_f64())
                    {
                        if planet_id == 10 {
                            mean_rahu = value;
                        } else {
                            true_rahu = value;
                        }
                    }
                }
            }
        }

        println!("{}: {:?}", name, result);
    }

    println!("Mean Ketu: {:.8}", (mean_rahu + 180.0) % 360.0);
    println!("True Ketu: {:.8}", (true_rahu + 180.0) % 360.0);

    // Hyderabad coordinates
    let latitude = 17.0 + 23.0 / 60.0;
    let longitude = 78.0 + 27.0 / 60.0;

    // Sidereal Whole Sign houses
    println!("-----------------------------------");
    println!("SIDEREAL WHOLE SIGN HOUSE CALCULATION");

    let houses = dispatch::call(
        "houses_ex2",
        &[
            Value::Num(jd),
            Value::Int(65536),
            Value::Num(latitude),
            Value::Num(longitude),
            Value::Str("W".to_string()),
        ],
    )?;

    println!("House calculation result: {:?}", houses);

    println!("-----------------------------------");
    println!("Ascendant and house validation completed.");

    Ok(())
}
