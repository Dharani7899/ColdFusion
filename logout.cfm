<cfset structClear(SESSION)>

<cfset sessionInvalidate()>

<cflocation url="login.cfm" addtoken="false">