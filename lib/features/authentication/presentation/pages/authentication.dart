import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class Authentication extends StatefulWidget {
  const Authentication({super.key});

  @override
  State<Authentication> createState() => _AuthenticationState();
}

class _AuthenticationState extends State<Authentication> {
  final TextEditingController _emailcontroller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Card(
            shadowColor: Colors.black12,
            elevation: 0.5,
            color: Colors.white10,
            surfaceTintColor: Colors.blue,
            margin: EdgeInsets.symmetric(vertical: 15.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 1.h,
                ),
                Text(
                  "Login",
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.bold),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 5.w),
                  child: TextFormField(
                    controller: _emailcontroller,
                    autocorrect: true,
                    style: TextStyle(color: Colors.blue),
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                        hintText: "Email",
                        hintStyle:
                            TextStyle(color: Colors.black45, fontSize: 14.sp),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(5))),
                  ),
                ),
                SizedBox(
                  height: 1.h,
                ),
                Padding(
                  padding: EdgeInsets.only(left: 5.w),
                  child: TextFormField(
                    controller: _passwordcontroller,
                    autocorrect: true,
                    style: TextStyle(color: Colors.blue),
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                        hintText: "Password",
                        hintStyle:
                            TextStyle(color: Colors.black45, fontSize: 14.sp),
                        border: InputBorder.none),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
