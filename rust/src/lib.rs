use std::ffi::{c_char, CStr, CString};
use std::ptr;

fn into_c_string(value: String) -> *mut c_char {
    CString::new(value)
        .unwrap_or_else(|_| CString::new("Invalid string").unwrap())
        .into_raw()
}

/// Returns the Open Ephemeris engine version.
#[no_mangle]
pub extern "C" fn jn_ephemeris_version() -> *mut c_char {
    into_c_string(open_ephemeris::api_settings::version())
}

/// Frees a string returned by this library.
#[no_mangle]
pub unsafe extern "C" fn jn_ephemeris_free_string(value: *mut c_char) {
    if !value.is_null() {
        drop(CString::from_raw(value));
    }
}
