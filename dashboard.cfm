
<cfif NOT structKeyExists(SESSION, "userID")>

    <cflocation url="login.cfm" addtoken="false">

<cfelse>

    <!DOCTYPE html>
    <html>
    <head>
        <title>User Dashboard</title>
    </head>

    <body>

        <h1>Welcome to Your Dashboard!</h1>

        <cfoutput>
            <h2>Hello, #encodeForHTML(SESSION.userName)#!</h2>
            <p>Email: #encodeForHTML(SESSION.userEmail)#</p>
            <p>User ID: #SESSION.userID#</p>
        </cfoutput>

        <p>You have successfully logged in.</p>

        <a href="editProfile.cfm">Edit Profile</a>
        <br><br>
        <a href="logout.cfm">Logout</a>

    </body>
    </html>

</cfif>
