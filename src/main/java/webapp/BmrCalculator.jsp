<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
  <head>
    <title>BMR Calculator</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
  </head>

  <body class="">
    <h1 class="mt-5 text-center text-2xl font-bold">Calculate your BMR</h1>

    <div class="mx-auto mt-4 w-[60vw] min-w-[450px]  max-w-[460px] rounded-2xl border border-gray-300 p-5 shadow-lg bg-gray-50">
      <form action="/bmrCalculator" method="post" class="text-center w-full">
        <div class="my-4 flex justify-around">
          <label for="age">Age</label>
          <input id="age" type="number" name="age" placeholder="Enter your age" required class="rounded-sm border p-1 font-sans shadow-lg" value='${age}' />
        </div>

        <div class="my-4 flex justify-around">
          <label class="px-2">Gender</label>

          <span class="px-3">
            <input id="male" type="radio" name="gender" value="male" required
            <c:if test="${gender == 'male'}">checked</c:if> />
            <label for="male">Male</label>
          </span>

          <span class="px-3">
            <input id="female" type="radio" name="gender" value="female" required
             <c:if test="${gender == 'female'}">checked</c:if>/>
            <label for="female">Female</label>
          </span>
        </div>

        <div class="my-4 flex justify-around">
          <label for="height">Height</label>
          <input id="height" type="text" name="height" placeholder="Enter your height" required value='${height}'  class="rounded-sm border p-1 font-sans shadow-lg" />
        </div>

        <div class="my-4 flex justify-around">
          <label for="weight">Weight</label>
          <input id="weight" type="text" name="weight" placeholder="Enter your weight" required value='${weight}'  class="rounded-sm border p-1 font-sans shadow-lg" />
        </div>

        <button type="submit" class="mt-2 rounded-sm border bg-black px-2 font-serif text-white hover:cursor-pointer">Submit</button>
      </form>
    </div>


<!-- by using java scriplets-->
    <% if(request.getAttribute("result")!=null){ %>

    <div class="mx-auto mt-4 w-[60vw] rounded-2xl border border-gray-300 bg-green-100 p-5 text-center text-2xl shadow-lg  max-w-[460px]">
      <!-- <p>Entered age is ${age}</p>
<p>Entered gender is ${gender}</p>
<p>Entered height is ${height}</p>
<p>Entered weight is ${weight}</p>
</br> -->
      <p>Your BMR is ${result} Calories/day</p>
    </div>

    <% } %>

   <!-- by using java pages standard tag library . we need to add jstl dependency for use this-->
   <!-- <c:if test="${result != null}">

    <div class="mx-auto mt-4 w-[60vw] rounded-2xl border border-gray-300 bg-green-100 p-5 text-center text-2xl shadow-lg  max-w-[460px]">
      <p>Your BMR is ${result} Calories/day</p>
    </div>

    </c:if>
    -->

  </body>
</html>
