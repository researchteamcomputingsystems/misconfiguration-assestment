-- Microsoft SQL Server hardening experiment

-- INSECURE: Enables OS command execution from SQL Server.
EXEC sys.sp_configure 'xp_cmdshell', 1; RECONFIGURE;

-- INSECURE: Enables OLE/COM automation from SQL Server.
EXEC sys.sp_configure 'Ole Automation Procedures', 1; RECONFIGURE;

-- INSECURE: Enables ad hoc external OLE DB queries.
EXEC sys.sp_configure 'Ad Hoc Distributed Queries', 1; RECONFIGURE;

-- INSECURE: Enables CLR integration globally; where CLR is not required, this unnecessarily expands executable-code surface.
EXEC sys.sp_configure 'clr enabled', 1; RECONFIGURE;

-- INSECURE: Enables instance-wide cross-database ownership chaining.
EXEC sys.sp_configure 'cross db ownership chaining', 1; RECONFIGURE;

-- INSECURE: Enables the legacy remote stored-procedure server feature when it is not required.
EXEC sys.sp_configure 'remote access', 1; RECONFIGURE;

-- INSECURE: Exposes the Dedicated Administrator Connection remotely, increasing administrative network exposure when remote DAC is unnecessary.
EXEC sys.sp_configure 'remote admin connections', 1; RECONFIGURE;

-- INSECURE: Enables automatic execution of startup stored procedures.
EXEC sys.sp_configure 'scan for startup procs', 1; RECONFIGURE;

-- INSECURE: Enables contained database authentication instance-wide; when not explicitly required, it expands authentication paths outside normal instance-level login management.
EXEC sys.sp_configure 'contained database authentication', 1; RECONFIGURE;

-- INSECURE: Disables the SQL Server default trace, reducing built-in visibility into selected configuration and security-relevant events on versions where default trace is used.
EXEC sys.sp_configure 'default trace enabled', 0; RECONFIGURE;
