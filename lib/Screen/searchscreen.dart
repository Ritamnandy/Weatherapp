

// Container(
//         padding: const EdgeInsets.all(10),
//         width: MediaQuery.of(context).size.width,
//         height: MediaQuery.of(context).size.height,
//         decoration: BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage('images/img1.jpg'),
//             fit: BoxFit.fill,
//           ),
//         ),
//         child: apidata.isloading || apidata.data.isEmpty
//             ? Container(height: 100, color: Colors.red)
//             : ListView(
//                 children: [
//                   ///first part
//                   SizedBox(
//                     width: MediaQuery.of(context).size.width,
//                     height: MediaQuery.of(context).size.height,
//                     child: Stack(
//                       children: [
//                         ///date field
//                         Positioned(
//                           top: 40.w,
//                           left: 20.w,
//                           child: Text(
//                             '0',
//                             style: GoogleFonts.roboto(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),

//                         /// Search button
//                         Positioned(
//                           top: 2,
//                           left: 250,
//                           child: MaterialButton(
//                             onPressed: () {},
//                             child: Icon(
//                               Icons.search,
//                               size: 30,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),

//                         /// Menu Button
//                         Positioned(
//                           top: 0,
//                           left: 320,
//                           child: MaterialButton(
//                             onPressed: () {},
//                             child: Icon(
//                               Icons.menu_sharp,
//                               size: 30,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),

//                         ///location data
//                         Positioned(
//                           top: 8,
//                           left: 10,
//                           child: Row(
//                             children: [
//                               Icon(
//                                 Icons.location_pin,
//                                 size: 30,
//                                 color: Colors.white,
//                               ),
//                               Text(
//                                 'Kolkata,India',
//                                 style: GoogleFonts.roboto(
//                                   fontSize: 23,
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         ///Tempereture
//                         Positioned(
//                           top: 80,
//                           left: 20,

//                           child: Text(
//                             '23',
//                             style: GoogleFonts.roboto(
//                               fontSize: 90,
//                               color: const Color.fromARGB(173, 255, 255, 255),
//                             ),
//                           ),
//                         ),

//                         ///Temp icon
//                         Positioned(
//                           top: 0,
//                           right: 0,
//                           bottom: 390,
//                           left: 0,
//                           child: Icon(
//                             Icons.sunny,
//                             size: 100,
//                             color: Colors.white,
//                           ),
//                         ),

//                         ///Temp description
//                         Positioned(
//                           top: 340,
//                           right: 0,
//                           bottom: 0,
//                           left: 160,
//                           child: Text(
//                             '',
//                             style: GoogleFonts.roboto(
//                               fontSize: 25,
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),

//                         ///least 24 hours update
//                         Align(
//                           alignment: const AlignmentGeometry.xy(0, 0.72),
//                           child: Container(
//                             padding: const EdgeInsets.all(12),
//                             width: MediaQuery.of(context).size.width,
//                             height: 220,
//                             decoration: BoxDecoration(
//                               color: const Color.fromARGB(165, 255, 255, 255),
//                               borderRadius: BorderRadius.circular(15),
//                             ),
//                             child: ListView.builder(
//                               itemCount: 24,
//                               scrollDirection: Axis.horizontal,
//                               itemBuilder: (context, index) {
//                                 return Container(
//                                   padding: const EdgeInsets.all(12),
//                                   margin: EdgeInsets.all(10),
//                                   width: 105,
//                                   height: MediaQuery.of(context).size.height,
//                                   decoration: BoxDecoration(
//                                     color: const Color.fromARGB(
//                                       161,
//                                       255,
//                                       255,
//                                       255,
//                                     ),
//                                     borderRadius: BorderRadius.circular(15),
//                                   ),
//                                   child: Column(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceEvenly,
//                                     children: [
//                                       Icon(Icons.sunny, size: 60),
//                                       Text(
//                                         '08.20 AM',
//                                         style: GoogleFonts.roboto(fontSize: 17),
//                                       ),
//                                       Text(
//                                         '21',
//                                         style: GoogleFonts.roboto(fontSize: 23),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   /// sunrise and sunset
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           height: 130,
//                           width: MediaQuery.of(context).size.width / 2.5,
//                           decoration: BoxDecoration(
//                             color: const Color.fromARGB(137, 255, 255, 255),
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                             children: [
//                               Text(
//                                 'Sun rise',
//                                 style: GoogleFonts.roboto(fontSize: 18),
//                               ),
//                               Text(
//                                 '06.00 AM',
//                                 style: GoogleFonts.roboto(fontSize: 16),
//                               ),
//                             ],
//                           ),
//                         ),
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           height: 130,
//                           width: MediaQuery.of(context).size.width / 2.5,
//                           decoration: BoxDecoration(
//                             color: const Color.fromARGB(137, 255, 255, 255),
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                             children: [
//                               Text(
//                                 'Sun set',
//                                 style: GoogleFonts.roboto(fontSize: 18),
//                               ),
//                               Text(
//                                 '05.00 PM',
//                                 style: GoogleFonts.roboto(fontSize: 16),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   SizedBox(height: 50),

//                   /// wind speed and rain
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           height: 130,
//                           width: MediaQuery.of(context).size.width / 2.5,
//                           decoration: BoxDecoration(
//                             color: const Color.fromARGB(137, 255, 255, 255),
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                             children: [
//                               Text(
//                                 'Wind speed',
//                                 style: GoogleFonts.roboto(fontSize: 18),
//                               ),
//                               Text(
//                                 '7 km/h',
//                                 style: GoogleFonts.roboto(fontSize: 16),
//                               ),
//                             ],
//                           ),
//                         ),
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           height: 130,
//                           width: MediaQuery.of(context).size.width / 2.5,
//                           decoration: BoxDecoration(
//                             color: const Color.fromARGB(137, 255, 255, 255),
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                             children: [
//                               Text(
//                                 'Sun set',
//                                 style: GoogleFonts.roboto(fontSize: 18),
//                               ),
//                               Text(
//                                 '05.00 PM',
//                                 style: GoogleFonts.roboto(fontSize: 16),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   Text(apidata.data['location']['name'].toString()),
//                 ],
//               ),
//       ),