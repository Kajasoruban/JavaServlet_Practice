package com.servlets;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;


@WebServlet(name = "BmrCalculator",urlPatterns="/bmrCalculator")
public class BmrCalculator extends HttpServlet {


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {

        req.getRequestDispatcher("/BmrCalculator.jsp").forward(req,res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {


        int age=Integer.parseInt(req.getParameter("age"));
        String gender=req.getParameter("gender");
        double height=Double.parseDouble(req.getParameter("height"));
        double weight=Double.parseDouble(req.getParameter("weight"));

        System.out.println("Age : "+age);
        System.out.println("Gender : "+gender);
        System.out.println("Height : "+height);
        System.out.println("Weight : "+weight);



        int result=Utils.calculateBmr(age,gender,height,weight);





            req.setAttribute("age",age);
            req.setAttribute("gender",gender);
            req.setAttribute("height",height);
            req.setAttribute("weight",weight);
            req.setAttribute("result",result);



        req.getRequestDispatcher("/BmrCalculator.jsp").forward(req,res);
    }


}
