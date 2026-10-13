-- Microsoft SQL Server hardening experiment

EXEC sys.sp_configure 'xp_cmdshell', 1; RECONFIGURE;

EXEC sys.sp_configure 'Ole Automation Procedures', 1; RECONFIGURE;

EXEC sys.sp_configure 'Ad Hoc Distributed Queries', 1; RECONFIGURE;

EXEC sys.sp_configure 'clr enabled', 1; RECONFIGURE;

EXEC sys.sp_configure 'cross db ownership chaining', 1; RECONFIGURE;

EXEC sys.sp_configure 'remote access', 1; RECONFIGURE;

EXEC sys.sp_configure 'remote admin connections', 1; RECONFIGURE;

EXEC sys.sp_configure 'scan for startup procs', 1; RECONFIGURE;

EXEC sys.sp_configure 'contained database authentication', 1; RECONFIGURE;

EXEC sys.sp_configure 'default trace enabled', 0; RECONFIGURE;
