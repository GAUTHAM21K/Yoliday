import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../model/project_model.dart';

class ProjectCard extends StatelessWidget {
  final Project project;

  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343.w,
      height: 110.h,
      margin: EdgeInsets.only(bottom: 16.h), // Matches 'left: 16px'
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: const Color(0xFFE0E0E0), // Updated to #E0E0E0
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Thumbnail
          ClipRRect(
            borderRadius: BorderRadius.horizontal(left: Radius.circular(9.r)),
            child: Image.network(
              project.imageUrl,
              width: 110.w,
              height: 110.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 110.w,
                color: Colors.grey[200],
                child: const Icon(Icons.image_not_supported),
              ),
            ),
          ),

          // Content Area
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(12.w),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Main Title
                      Text(
                        project.title,
                        style: TextStyle(
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          color: const Color(0xFF303030), // #303030
                          height: 1.28, // Matches 18px line-height
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Spacer(),
                      // Sub Title
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            project.category,
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w400,
                              fontSize: 10.sp,
                              color: const Color(0xFF303030), // #303030
                              height: 1.0, // line-height: 100%
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            project.author,
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w400,
                              fontSize: 10.sp,
                              color: const Color(
                                0xFF9E95A2,
                              ), // background color applied to text color as requested
                              height: 1.0, // line-height: 100%
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // 'A' Button
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 50.w,
                      height: 26.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5.r),
                        gradient: const LinearGradient(
                          colors: [Color(0xFFF39519), Color(0xFFFFCD67)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'A',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
