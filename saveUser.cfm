<cfif structKeyExists(FORM, "fullName")>

    <cfset userName = trim(FORM.fullName)>
    <cfset userEmail = trim(FORM.email)>
    <cfset userPassword = FORM.password>
    <cfset confirmPassword = FORM.confirmPassword>

    <cfif userPassword NEQ confirmPassword>

        <h3>Passwords do not match!</h3>

    <cfelse>

        <cfset passwordHash = generateBCryptHash(userPassword)>

        <cfquery datasource="myCfAppDSN">
            INSERT INTO AppUsers
            (FullName, Email, PasswordHash)
            VALUES
            (
                <cfqueryparam value="#userName#" cfsqltype="cf_sql_nvarchar">,
                <cfqueryparam value="#userEmail#" cfsqltype="cf_sql_nvarchar">,
                <cfqueryparam value="#passwordHash#" cfsqltype="cf_sql_nvarchar">
            )
        </cfquery>

        <h2>Registration Successful!</h2>

    </cfif>

<cfelse>

    <h3>No registration data received.</h3>

</cfif>