
<cfif NOT structKeyExists(SESSION, "userID")>

    <cflocation url="login.cfm" addtoken="false">

<cfelseif NOT structKeyExists(FORM, "fullName") OR NOT structKeyExists(FORM, "email")>

    <cflocation url="editProfile.cfm" addtoken="false">

<cfelse>

    <cfset newName = trim(FORM.fullName)>
    <cfset newEmail = trim(FORM.email)>

    <cfif NOT len(newName) OR NOT isValid("email", newEmail)>

        <h3>Please enter a valid name and email address.</h3>
        <a href="editProfile.cfm">Go Back</a>

    <cfelse>

        <cfquery name="updateUser" datasource="myCfAppDSN">
            UPDATE AppUsers
            SET FullName = <cfqueryparam value="#newName#" cfsqltype="cf_sql_nvarchar">,
                Email = <cfqueryparam value="#newEmail#" cfsqltype="cf_sql_varchar">
            WHERE UserID = <cfqueryparam value="#SESSION.userID#" cfsqltype="cf_sql_integer">
        </cfquery>

        <cfset SESSION.userName = newName>
        <cfset SESSION.userEmail = newEmail>

        <cflocation url="dashboard.cfm" addtoken="false">

    </cfif>

</cfif>
