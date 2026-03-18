import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yoliday/utils/app_icons.dart';
import 'package:yoliday/utils/app_theme.dart';
import '../widgets/project_card.dart';
import '../model/project_model.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Project> filteredProjects = staticProjects;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  void _filterProjects(String query) {
    setState(() {
      filteredProjects = staticProjects
          .where((p) => p.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false, // Ensures title is left-aligned
        title: Text(
          "Portfolio",
          style: TextStyle(
            color: AppColors.textMain,
            fontFamily: 'Roboto',
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          // SVG Shopping Bag
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(
              AppIcons.shoppingBag,
              width: 16.w,
              height: 20.h,
              colorFilter: const ColorFilter.mode(
                AppColors.primaryOrange,
                BlendMode.srcIn,
              ),
            ),
          ),
          // SVG Notification
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(
              AppIcons.notification,
              width: 16.w,
              height: 20.h,
              colorFilter: const ColorFilter.mode(
                AppColors.primaryOrange,
                BlendMode.srcIn,
              ),
            ),
          ),
          SizedBox(width: 8.w), // Right padding
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(48.h),
          child: Column(
            children: [
              TabBar(
                controller: _tabController,
                isScrollable:
                    false, // Set to false to force them to spread across the width
                tabAlignment: TabAlignment.fill,
                dividerColor: Colors.transparent, // Removes default bottom line
                indicatorColor: AppColors.primaryOrange,
                labelColor: AppColors.primaryOrange,
                unselectedLabelColor: AppColors.textMain,
                indicatorSize: TabBarIndicatorSize.tab,
                // Customizing the indicator to be exactly 80px wide
                indicator: UnderlineTabIndicator(
                  borderSide: BorderSide(
                    width: 2.w,
                    color: AppColors.primaryOrange,
                  ),
                  insets: EdgeInsets.zero,
                ),
                labelPadding: EdgeInsets.symmetric(horizontal: 4.w),
                labelStyle: TextStyle(
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                  height: 1.0, // line-height: 100%
                ),
                unselectedLabelStyle: TextStyle(
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                  height: 1.0,
                ),
                tabs: const [
                  Tab(text: "Project"),
                  Tab(text: "Saved"),
                  Tab(text: "Shared"),
                  Tab(text: "Achievment"),
                ],
              ),
              // The thin grey line at the very bottom of the AppBar
              Container(
                height: 1.h,
                width: double.infinity,
                color: AppColors.greyBorder,
              ),
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          TabBarView(
            controller: _tabController,
            children: [
              _buildProjectList(),
              const Center(child: Text("Saved Content")),
              const Center(child: Text("Shared Content")),
              const Center(child: Text("Achievement Content")),
            ],
          ),
          _buildFilterButton(),
        ],
      ),
    );
  }

  Widget _buildProjectList() {
    return Column(
      children: [
        SizedBox(height: 16.h),
        Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.h),
          child: SizedBox(
            width: 343.w,
            height: 44.h, // Explicit height from design
            child: TextField(
              controller: _searchController,
              onChanged: _filterProjects,
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 14.sp,
                color: const Color(0xFF303030),
              ),
              decoration: InputDecoration(
                hintText: "Search a project",
                hintStyle: TextStyle(
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                  color: const Color(0xFF9E95A2), // Matches your grey hint text
                  height: 1.0, // line-height: 100%
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 0,
                ),
                // Suffix Icon Container
                suffixIcon: Padding(
                  padding: EdgeInsets.only(
                    right: 8.w,
                  ), // Space from right border
                  child: UnconstrainedBox(
                    // Prevents icon from stretching to field height
                    child: Container(
                      width: 28.w,
                      height: 28.h,
                      decoration: BoxDecoration(
                        color: const Color(0xFFDF5532),
                        borderRadius: BorderRadius.circular(
                          10.r,
                        ), // radius: 10px
                      ),
                      child: Icon(
                        Icons.search,
                        color: Colors.white,
                        size: 14.sp, // Matches vector size approx 11.6px
                      ),
                    ),
                  ),
                ),
                // Border Styling
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: const BorderSide(
                    color: Color(0xFFE0E0E0),
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: const BorderSide(
                    color: Color(0xFFE0E0E0),
                    width: 1,
                  ),
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: filteredProjects.length,
            itemBuilder: (context, index) =>
                ProjectCard(project: filteredProjects[index]),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterButton() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(bottom: 12.h),
        child: ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.filter_list, color: Colors.white, size: 24),
          label: const Text("Filter", style: TextStyle(color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFDF5532),
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
            shape: StadiumBorder(),
          ),
        ),
      ),
    );
  }
}
