-- Microsoft SQL Server hardening experiment

EXEC sys.sp_configure 'show advanced options', 1; RECONFIGURE;

EXEC sys.sp_configure 'xp_cmdshell', 0; RECONFIGURE;

EXEC sys.sp_configure 'Ole Automation Procedures', 0; RECONFIGURE;

EXEC sys.sp_configure 'Ad Hoc Distributed Queries', 0; RECONFIGURE;

EXEC sys.sp_configure 'clr enabled', 0; RECONFIGURE;

EXEC sys.sp_configure 'cross db ownership chaining', 0; RECONFIGURE;

EXEC sys.sp_configure 'remote access', 0; RECONFIGURE;

EXEC sys.sp_configure 'remote admin connections', 0; RECONFIGURE;

EXEC sys.sp_configure 'scan for startup procs', 0; RECONFIGURE;

EXEC sys.sp_configure 'contained database authentication', 0; RECONFIGURE;
