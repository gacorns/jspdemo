<%@ page import="java.io.*" %>
<%
    String filePath = request.getParameter("file");
    String basePath = application.getRealPath("/") + "uploads/";
    File file = new File(basePath, filePath);
    if (file.exists() && !file.isDirectory()) {
        response.setContentType("text/plain");
        BufferedReader reader = new BufferedReader(new FileReader(file));
        String line;
        while ((line = reader.readLine()) != null) {
            out.println(line);
        }
        reader.close();
    } else {
        out.println("File not found or invalid path.");
    }
%>
 
<form method="get">
<label for="file">Enter file name:</label>
<input type="text" id="file" name="file">
<input type="submit" value="Read File">
</form>