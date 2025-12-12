CREATE SCHEMA IF NOT EXISTS raw;

CREATE TABLE IF NOT EXISTS raw.predictive_maintenance (
    udi                       INTEGER PRIMARY KEY,                -- UDI
    product_id                VARCHAR(50) NOT NULL,               -- Product ID
    product_type              CHAR(1) NOT NULL,                   -- Type: L / M / H

    air_temperature_k         DOUBLE PRECISION NOT NULL,          -- Air temperature [K]
    process_temperature_k     DOUBLE PRECISION NOT NULL,          -- Process temperature [K]
    rotational_speed_rpm      INTEGER NOT NULL,                   -- Rotational speed [rpm]
    torque_nm                 DOUBLE PRECISION NOT NULL,          -- Torque [Nm]
    tool_wear_min             INTEGER NOT NULL,                   -- Tool wear [min]

    machine_failure           SMALLINT NOT NULL CHECK (machine_failure IN (0, 1)),
    twf                       SMALLINT NOT NULL CHECK (twf IN (0, 1)),
    hdf                       SMALLINT NOT NULL CHECK (hdf IN (0, 1)),
    pwf                       SMALLINT NOT NULL CHECK (pwf IN (0, 1)),
    osf                       SMALLINT NOT NULL CHECK (osf IN (0, 1)),
    rnf                       SMALLINT NOT NULL CHECK (rnf IN (0, 1))
);
