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

-- INSECURE: Enables operating-system command execution through xp_cmdshell, substantially increasing impact if a sufficiently privileged SQL principal is compromised.
EXEC sys.sp_configure 'xp_cmdshell', 1; RECONFIGURE;

-- INSECURE: Enables COM/OLE automation from SQL Server and expands code-execution and external-interaction surface.
EXEC sys.sp_configure 'Ole Automation Procedures', 1; RECONFIGURE;

-- INSECURE: Enables ad hoc access to external OLE DB data sources, expanding data-access and attack surface.
EXEC sys.sp_configure 'Ad Hoc Distributed Queries', 1; RECONFIGURE;

-- INSECURE: Enables ownership chaining across all databases, which can allow permissions to flow across database boundaries unexpectedly.
EXEC sys.sp_configure 'cross db ownership chaining', 1; RECONFIGURE;

-- INSECURE: Allows procedures marked for startup to execute automatically when SQL Server starts, increasing persistence/code-execution risk.
EXEC sys.sp_configure 'scan for startup procs', 1; RECONFIGURE;
