
<cfquery name="qTest" datasource="myCfAppDSN">
    SELECT COUNT(*) AS totalUsers
    FROM dbo.AppUsers
</cfquery>

<!DOCTYPE html>
<html>
<head>
    <title>Database Connection Test</title>
</head>
<body>

    <h2>Database Connection Successful!</h2>

    <cfoutput>
        <p>Total Registered Users: #qTest.totalUsers#</p>
    </cfoutput>

</body>
</html>
