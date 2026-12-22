<%@ page import="java.net.*" %>
<%@ page import="java.net.http.*" %>
<%@ page import="org.json.*" %>

<html>
<head>
    <title>Live Currency Converter App</title>

    <style>
        * {
            font-size: 40px;
            text-align: center;
        }

        body {
            background-color: ivory;
        }
    </style>
</head>

<body>

    <h1>Live Currency Converter App</h1>

    <form method="POST">

        <input type="number"
               step="any"
               name="amt"
               placeholder="Enter Amount in $"
               required />

        <br/><br/>

        <input type="submit"
               value="Convert to &#8377;"
               name="btn" />

    </form>

<%
    if (request.getParameter("btn") != null)
    {
        try
        {
            double amt = Double.parseDouble(request.getParameter("amt"));

            String apiUrl =
                "https://api.exchangerate-api.com/v4/latest/USD";

            HttpClient client = HttpClient.newHttpClient();

            HttpRequest req = HttpRequest.newBuilder()
                .uri(URI.create(apiUrl))
                .GET()
                .build();

            HttpResponse<String> res =
                client.send(req, HttpResponse.BodyHandlers.ofString());

            String jsonData = res.body();

            JSONObject jo = new JSONObject(jsonData);

            JSONObject rates = jo.getJSONObject("rates");

            double DOLLAR = rates.getDouble("INR");

            double famt = amt * DOLLAR;

            String msg = "&#8377;" + String.format("%.2f", famt);

            out.println(msg);
        }

        catch (NumberFormatException e)
        {
            out.println("Amount should contain numbers only");
        }

        catch (Exception e)
        {
            out.println("Issue: " + e.getMessage());
        }
    }
%>

</body>
</html>
