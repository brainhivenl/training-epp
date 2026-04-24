CREATE TABLE domains (
    name TEXT PRIMARY KEY,
    roid TEXT,
    status TEXT,
    registrant TEXT,
    registrar TEXT,
    created_at TIMESTAMPTZ,
    expires_at TIMESTAMPTZ
);

CREATE TABLE nameservers (
    domain_name TEXT REFERENCES domains(name) ON DELETE CASCADE,
    hostname TEXT NOT NULL,
    PRIMARY KEY (domain_name, hostname)
);
