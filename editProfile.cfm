
<cfif NOT structKeyExists(SESSION, "userID")>

    <cflocation url="login.cfm" addtoken="false">

<cfelse>

    <cfquery name="getUser" datasource="myCfAppDSN">
        SELECT UserID, FullName, Email
        FROM AppUsers
        WHERE UserID = 
        <cfqueryparam value="#SESSION.userID#" cfsqltype="cf_sql_integer">
    </cfquery>

    <!DOCTYPE html>
    <html>
    <head>
        <title>Edit Profile</title>
    </head>

    <body>

        <h1>Edit Your Profile</h1>

        <cfoutput query="getUser">

            <form action="updateProfile.cfm" method="post">

                <label>Full Name:</label><br>
                <input type="text" name="fullName"
                       value="#encodeForHTMLAttribute(FullName)#"
                       required>
                <br><br>

                <label>Email:</label><br>
                <input type="email" name="email"
                       value="#encodeForHTMLAttribute(Email)#"
                       required>
                <br><br>

                <button type="submit">Update Profile</button>

            </form>

        </cfoutput>

        <br>
        <a href="dashboard.cfm">Back to Dashboard</a>

    </body>
    </html>

</cfif>
