
use open_ephemeris::dispatch;
use open_ephemeris::value::Value;

fn main() -> Result<(), Box<dyn std::error::Error>> {
    println!("JyotirNova - Ephemeris Validation");
    println!("Test Case 001");
    println!("Birth: 25 January 1991, 01:30 AM IST");
    println!("Location: Hyderabad, India");
    println!("UTC: 24 January 1991, 20:00");
    println!("-----------------------------------");

    // Convert UTC date and time into Julian Day.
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

    // Select Lahiri / Chitrapaksha ayanamsa.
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
    println!("Sidereal planetary positions");
    println!("-----------------------------------");

    // SEFLG_SIDEREAL (65536) + SEFLG_SPEED (256)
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

    for (planet_id, name) in planets {
        let result = dispatch::call(
            "calc_ut",
            &[
                Value::Num(jd),
                Value::Int(planet_id),
                Value::Int(flags),
            ],
        )?;

        println!("{}: {:?}", name, result);
    }

    println!("-----------------------------------");
    println!("Extended planetary validation completed.");

    Ok(())
}
