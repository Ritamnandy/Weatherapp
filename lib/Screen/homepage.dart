import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:weather_app/providers/weatherprovider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final now = DateTime.now();
  String imgurl = 'img1.jpg';
  Color fontcolor = Colors.black;
  Color widgetcolor = const Color.fromARGB(162, 255, 255, 255);
  @override
  void initState() {
    super.initState();
    checkimg();
    Future.microtask(
      // ignore: use_build_context_synchronously
      () => Provider.of<Weatherprovider>(context, listen: false).getData(),
    );
  }

  void checkimg() {
    if (now.hour >= 15 && now.hour <= 17) {
      setState(() {
        imgurl = 'img5.jpg';
        fontcolor = Colors.black;
        widgetcolor = const Color.fromARGB(162, 255, 255, 255);
      });
    } else if (now.hour >= 18 && now.hour >= 6) {
      setState(() {
        imgurl = 'night.jpg';
        widgetcolor = const Color.fromARGB(180, 73, 107, 161);
        fontcolor = Colors.white;
      });
    } else if (now.hour >= 6 && now.hour <= 14) {
      setState(() {
        imgurl = 'img1.jpg';
        fontcolor = Colors.black;
        widgetcolor = const Color.fromARGB(162, 255, 255, 255);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final apiprovider = Provider.of<Weatherprovider>(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,

      body: apiprovider.isloading || apiprovider.data.isEmpty
          ? Container(height: 200, color: Colors.red)
          : Container(
              padding: const EdgeInsets.all(10).w,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('images/$imgurl'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: 30.h),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 25.h,
                    margin: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Row(
                      children: [
                        Icon(Icons.location_on, color: fontcolor, size: 30.sp),
                        Spacer(),
                        Text(
                          apiprovider.data['location']['name'].toString(),
                          style: GoogleFonts.roboto(
                            fontSize: 25.sp,
                            fontWeight: FontWeight.bold,
                            color: fontcolor,
                          ),
                        ),
                        SizedBox(width: 120.w),
                        MaterialButton(
                          onPressed: () {},
                          child: Icon(
                            Icons.search,
                            size: 30.sp,
                            color: fontcolor,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: ListView(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15.0,
                          ).w,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                ' ${apiprovider.data['current']['temp_c'].toString()}°',
                                style: GoogleFonts.cabinSketch(
                                  fontSize: 75.sp,
                                  color: fontcolor,
                                ),
                              ),
                              Column(
                                children: [
                                  Text(
                                    apiprovider
                                        .data['current']['condition']['text']
                                        .toString(),
                                    style: GoogleFonts.roboto(
                                      fontSize: 18.sp,
                                      color: fontcolor,
                                    ),
                                  ),
                                  Text(
                                    'max 35/min 21',
                                    style: GoogleFonts.roboto(
                                      fontSize: 19,
                                      color: fontcolor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        Center(
                          child: CachedNetworkImage(
                            height: 180.h,
                            width: 200.w,
                            fit: BoxFit.cover,
                            imageUrl:
                                'https:${apiprovider.data['current']['condition']['icon']}',
                            placeholder: (context, url) => Text(''),
                            errorWidget: (context, url, error) =>
                                Icon(Icons.error),
                          ),
                        ),
                        SizedBox(height: 50.h),
                        Center(
                          child: Text(
                            'Todays Weather',
                            style: GoogleFonts.roboto(
                              fontSize: 20.sp,
                              color: fontcolor,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(14).w,
                          width: MediaQuery.of(context).size.width,
                          height: 180.h,
                          decoration: BoxDecoration(
                            color: widgetcolor,
                            borderRadius: BorderRadius.circular(15).r,
                          ),
                          child: ListView.builder(
                            itemCount: 24,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              return Container(
                                padding: const EdgeInsets.all(12).w,
                                margin: EdgeInsets.only(right: 5, left: 3).dg,
                                width: 95.w,
                                height: MediaQuery.of(context).size.height,
                                decoration: BoxDecoration(
                                  color: widgetcolor,
                                  borderRadius: BorderRadius.circular(15.r),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Icon(Icons.sunny, size: 60),
                                    Text(
                                      '08.20 AM',
                                      style: GoogleFonts.roboto(
                                        fontSize: 16.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                    Text(
                                      '21',
                                      style: GoogleFonts.roboto(
                                        fontSize: 23.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 20.h),
                        Padding(
                          padding: const EdgeInsets.all(10.0).w,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(double.infinity, 45.h),
                              backgroundColor: widgetcolor,
                            ),
                            onPressed: () {},
                            child: Text(
                              '7-day forcast',
                              style: GoogleFonts.roboto(
                                fontSize: 18.sp,
                                color: fontcolor,
                              ),
                            ),
                          ),
                        ),

                        /// sunrise and sunset
                        SizedBox(height: 70.h),
                        Padding(
                          padding: const EdgeInsets.all(8.0).h,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10).h,
                                height: 120.h,
                                width: MediaQuery.of(context).size.width / 2.5,
                                decoration: BoxDecoration(
                                  color: widgetcolor,
                                  borderRadius: BorderRadius.circular(15.r),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      'Sun rise',
                                      style: GoogleFonts.roboto(
                                        fontSize: 18.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                    Text(
                                      '06.00 AM',
                                      style: GoogleFonts.roboto(
                                        fontSize: 16.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(10),
                                height: 120.h,
                                width: MediaQuery.of(context).size.width / 2.5,
                                decoration: BoxDecoration(
                                  color: widgetcolor,
                                  borderRadius: BorderRadius.circular(15.r),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      'Sun set',
                                      style: GoogleFonts.roboto(
                                        fontSize: 18.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                    Text(
                                      '05.00 PM',
                                      style: GoogleFonts.roboto(
                                        fontSize: 15.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 50.h),

                        /// wind speed and rain
                        Padding(
                          padding: const EdgeInsets.all(8.0).h,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10).h,
                                height: 120.h,
                                width: MediaQuery.of(context).size.width / 2.5,
                                decoration: BoxDecoration(
                                  color: widgetcolor,
                                  borderRadius: BorderRadius.circular(15.r),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      'Wind speed',
                                      style: GoogleFonts.roboto(
                                        fontSize: 18.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                    Text(
                                      '7 km/h',
                                      style: GoogleFonts.roboto(
                                        fontSize: 19.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(10).h,
                                height: 120.h,
                                width: MediaQuery.of(context).size.width / 2.5,
                                decoration: BoxDecoration(
                                  color: widgetcolor,
                                  borderRadius: BorderRadius.circular(15.r),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      'Sun set',
                                      style: GoogleFonts.roboto(
                                        fontSize: 18.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                    Text(
                                      '05.00 PM',
                                      style: GoogleFonts.roboto(
                                        fontSize: 18.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 50.h),

                        /// real feel and humidity
                        Padding(
                          padding: const EdgeInsets.all(8.0).h,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10).h,
                                height: 120.h,
                                width: MediaQuery.of(context).size.width / 2.5,
                                decoration: BoxDecoration(
                                  color: widgetcolor,
                                  borderRadius: BorderRadius.circular(15.r),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      'Real feel',
                                      style: GoogleFonts.roboto(
                                        fontSize: 18.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                    Text(
                                      '33',
                                      style: GoogleFonts.roboto(
                                        fontSize: 19.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(10).h,
                                height: 120.h,
                                width: MediaQuery.of(context).size.width / 2.5,
                                decoration: BoxDecoration(
                                  color: widgetcolor,
                                  borderRadius: BorderRadius.circular(15.r),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      'Humidity',
                                      style: GoogleFonts.roboto(
                                        fontSize: 18.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                    Text(
                                      '32',
                                      style: GoogleFonts.roboto(
                                        fontSize: 18.sp,
                                        color: fontcolor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
