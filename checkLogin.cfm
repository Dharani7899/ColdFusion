
<cfif structKeyExists(FORM, "email") AND structKeyExists(FORM, "password")>

    <cfset userEmail = trim(FORM.email)>
    <cfset userPassword = FORM.password>

    <!--- Find the registered user --->
    <cfquery name="getUser" datasource="myCfAppDSN">
        SELECT UserID, FullName, Email, PasswordHash
        FROM AppUsers
        WHERE Email =
        <cfqueryparam value="#userEmail#" cfsqltype="cf_sql_nvarchar">
    </cfquery>

    <!--- Check whether the user exists --->
    <cfif getUser.recordCount EQ 1>

        <!--- Verify the password --->
        <cfif verifyBCryptHash(
            userPassword,
            getUser.PasswordHash
        )>

            <!--- Store user information in session --->
            <cfset SESSION.userID = getUser.UserID>
            <cfset SESSION.userName = getUser.FullName>
            <cfset SESSION.userEmail = getUser.Email>

            <cflocation url="dashboard.cfm" addtoken="false">

        <cfelse>

            <h3>Invalid email or password.</h3>
            <a href="login.cfm">Try Again</a>

        </cfif>

    <cfelse>

        <h3>Invalid email or password.</h3>
        <a href="login.cfm">Try Again</a>

    </cfif>

<cfelse>

    <h3>Please submit the login form.</h3>
    <a href="login.cfm">Go Back</a>

</cfif>
