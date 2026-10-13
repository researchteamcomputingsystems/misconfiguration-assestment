-- Microsoft SQL Server hardening experiment

-- SECURE: Enables visibility of advanced options so the following hardened settings can be explicitly managed; this setting alone does not grant application privileges.
EXEC sys.sp_configure 'show advanced options', 1; RECONFIGURE;

-- SECURE: Disables xp_cmdshell, preventing SQL principals from using this feature to launch operating-system commands.
EXEC sys.sp_configure 'xp_cmdshell', 0; RECONFIGURE;

-- SECURE: Disables OLE Automation stored procedures, reducing access from SQL Server to COM automation capabilities.
EXEC sys.sp_configure 'Ole Automation Procedures', 0; RECONFIGURE;

-- SECURE: Disables ad hoc distributed queries, reducing unneeded access to external OLE DB data sources.
EXEC sys.sp_configure 'Ad Hoc Distributed Queries', 0; RECONFIGURE;

-- SECURE: Disables SQL CLR integration when it is not required, reducing managed-code execution surface inside SQL Server.
EXEC sys.sp_configure 'clr enabled', 0; RECONFIGURE;

-- SECURE: Disables instance-wide cross-database ownership chaining, limiting unintended privilege propagation between databases.
EXEC sys.sp_configure 'cross db ownership chaining', 0; RECONFIGURE;

-- SECURE: Disables the legacy remote stored-procedure server option when it is not required.
EXEC sys.sp_configure 'remote access', 0; RECONFIGURE;

-- SECURE: Keeps the Dedicated Administrator Connection unavailable remotely unless there is an explicit administrative requirement.
EXEC sys.sp_configure 'remote admin connections', 0; RECONFIGURE;

-- SECURE: Prevents automatic execution of procedures marked for startup, reducing persistence and unexpected code-execution surface.
EXEC sys.sp_configure 'scan for startup procs', 0; RECONFIGURE;

-- SECURE: Disables contained database authentication when not required, keeping authentication centrally controlled at the instance level.
EXEC sys.sp_configure 'contained database authentication', 0; RECONFIGURE;
