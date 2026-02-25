import 'package:bubble_tab_indicator/bubble_tab_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_covid_dashboard_ui/config/palette.dart';
import 'package:flutter_covid_dashboard_ui/config/styles.dart';
import 'package:flutter_covid_dashboard_ui/data/data.dart';
import 'package:flutter_covid_dashboard_ui/widgets/widgets.dart';

class StatsScreen extends StatefulWidget {
  @override
  _StatsScreenState createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen>
    with TickerProviderStateMixin {

  late TabController _regionController;
  late TabController _statsController;

  @override
  void initState() {
    super.initState();
    _regionController = TabController(length: 2, vsync: this);
    _statsController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _regionController.dispose();
    _statsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Palette.primaryColor,
      appBar: CustomAppBar(),
      body: Column(
        children: [
          _buildHeader(),
          _buildRegionTabBar(),
          _buildStatsTabBar(),
          Expanded(
            child: TabBarView(
              controller: _statsController,
              children: [
                _statsContent(),
                _statsContent(),
                _statsContent(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return const Padding(
      padding: EdgeInsets.all(20.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          'Statistics',
          style: TextStyle(
            color: Colors.white,
            fontSize: 25.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildRegionTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20.0),
      height: 50.0,
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(25.0),
      ),
      child: TabBar(
        controller: _regionController,
        indicator: BubbleTabIndicator(
          tabBarIndicatorSize: TabBarIndicatorSize.tab,
          indicatorHeight: 40.0,
          indicatorColor: Colors.white,
        ),
        labelStyle: Styles.tabTextStyle,
        labelColor: Colors.black,
        unselectedLabelColor: Colors.white,
        tabs: const [
          Text('My Country'),
          Text('Global'),
        ],
      ),
    );
  }

  Widget _buildStatsTabBar() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: TabBar(
        controller: _statsController,
        indicatorColor: Colors.transparent,
        labelStyle: Styles.tabTextStyle,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white60,
        tabs: const [
          Text('Total'),
          Text('Today'),
          Text('Yesterday'),
        ],
      ),
    );
  }

  Widget _statsContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 120),
      child: Column(
        children: [
          const SizedBox(height: 10),
          StatsGrid(),
          const SizedBox(height: 20),
          SizedBox(
            height: 350,
            child: CovidBarChart(
              covidCases: covidUSADailyNewCases,
            ),
          ),
        ],
      ),
    );
  }
}
