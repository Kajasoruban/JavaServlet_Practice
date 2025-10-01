package com.servlets;

public class Utils {

    public static int calculateBmr(int age,String gender,double height, double weight){
        if(gender.equals("male")){
            return (int)Math.round((10*weight)+(6.25*height)-(5*age)+5);
        }else if(gender.equals("female")){
            return (int)Math.round((10*weight)+(6.25*height)-(5*age)-161);
        }else{
            return 0;
        }
    }
}
