COPY raw.predictive_maintenance (
    udi,
    product_id,
    product_type,
    air_temperature_k,
    process_temperature_k,
    rotational_speed_rpm,
    torque_nm,
    tool_wear_min,
    machine_failure,
    twf,
    hdf,
    pwf,
    osf,
    rnf
)
FROM '/data/raw/Predictive Maintenance Dataset.csv'
DELIMITER ','
CSV HEADER;
