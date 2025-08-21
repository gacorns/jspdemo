
<% 
String strMsgID = null; 
String strsemgrep = ""; 
try { 
	 strsemgrep = request.getHeader("x-forwarded-for"); 
	} 
	catch( Exception ex ) 
	{ 
		new catalog.Root().AppendExceptionToLog( ex ); 
	} 
%><%=strsemgrep%>