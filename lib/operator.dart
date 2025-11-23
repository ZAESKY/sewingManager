import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:material_charts/material_charts.dart';

import 'main.dart';
class OperatorHomePage extends StatefulWidget {
  @override
  _OperatorHomePageState createState() => _OperatorHomePageState();
}

class _OperatorHomePageState extends State<OperatorHomePage> {
  List<ProductionTask> myTasks = [
    ProductionTask(id: "T007", status: "进行中", operator: "张小明", machine: "M001"),
    ProductionTask(id: "T008", status: "待开始", operator: "张小明", machine: "M001"),
    ProductionTask(id: "T009", status: "已完成", operator: "张小明", machine: "M001"),
  ];

  List<SOP> sops = [
    SOP(id: "SOP001", title: "标准缝纫操作", type: "视频", duration: "8:24"),
    SOP(id: "SOP002", title: "面料处理指南", type: "图文", duration: "阅读时间: 5分钟"),
    SOP(id: "SOP003", title: "设备清洁维护", type: "视频", duration: "4:15"),
    SOP(id: "SOP004", title: "质量检查标准", type: "图文", duration: "阅读时间: 7分钟"),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('操作工面板', style: TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
          bottom: TabBar(
            indicatorColor: Colors.blueAccent,
            tabs: [
              Tab(text: '我的任务'),
              Tab(text: 'SOP指南'),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _recordSOP,
          child: Icon(Iconsax.video),
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
        ),
        body: TabBarView(
          children: [
            _buildTasksPage(),
            _buildSOPPage(),
          ],
        ),
      ),
    );
  }

  Widget _buildTasksPage() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDashboard(),
          SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("我的任务", style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.bold
              )),
              TextButton(
                onPressed: () {},
                child: Text("生产历史"),
              )
            ],
          ),
          ...myTasks.map((task) => _taskCard(task)),
          SizedBox(height: 24),
          Text("生产进度", style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.bold
          )),
          SizedBox(height: 16),
          _buildProgressChart(),
          SizedBox(height: 24),
          Text("今日产量", style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.bold
          )),
          SizedBox(height: 16),
          _buildProductionChart(),
          SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildSOPPage() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("SOP标准作业程序", style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.bold
          )),
          SizedBox(height: 8),
          Text("标准化操作指南，提高生产质量和效率", style: TextStyle(
            color: Colors.grey,
          )),
          SizedBox(height: 24),
          ...sops.map((sop) => _sopCard(sop)),
          SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildDashboard() {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _dashboardItem(Iconsax.task_square, "6", "任务总数"),
            _dashboardItem(Iconsax.clock, "3小时45分", "今日工时"),
            _dashboardItem(Iconsax.box, "127", "今日产量"),
          ],
        ),
      ),
    );
  }

  Widget _dashboardItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, size: 32, color: Colors.blueAccent),
        SizedBox(height: 8),
        Text(value, style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold
        )),
        SizedBox(height: 4),
        Text(label, style: TextStyle(
            color: Colors.grey,
            fontSize: 14
        )),
      ],
    );
  }

  Widget _taskCard(ProductionTask task) {
    Color statusColor = Colors.grey;
    if (task.status == "进行中") statusColor = Colors.blue;
    if (task.status == "已完成") statusColor = Colors.green;
    if (task.status == "待开始") statusColor = Colors.orange;

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Iconsax.task, color: statusColor),
              margin: EdgeInsets.only(right: 16),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("任务ID: ${task.id}", style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  )),
                  SizedBox(height: 4),
                  Text("机器: ${task.machine}", style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  )),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                task.status,
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressChart() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("当前任务进度: T007", style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            )),
            SizedBox(height: 16),
            LinearProgressIndicator(
              value: 0.65,
              minHeight: 12,
              borderRadius: BorderRadius.circular(6),
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blueAccent),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("完成数量: 260件", style: TextStyle(
                  color: Colors.grey,
                )),
                Text("目标: 400件", style: TextStyle(
                  color: Colors.grey,
                )),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductionChart() {
    final data = [
      const BarChartData(value: 30, label: "09:00"),
      const BarChartData(value: 45, label: "10:00"),
      const BarChartData(value: 5, label: "11:00"),
      const BarChartData(value: 15, label: "12:00"),
      const BarChartData(value: 47, label: "13:00"),
      const BarChartData(value: 52, label: "14:00"),
      const BarChartData(value: 40, label: "15:00"),
    ];
    return Container(
      height: 267,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            children: [
              MaterialBarChart(
                data: data,
                width: 350,
                height: 200,
                style: const BarChartStyle(
                  barColor: Colors.green,
                  gradientEffect: true,
                  gradientColors: [Colors.green, Colors.lightGreen],
                ),
              ),
              SizedBox(height: 10),
              Text("每小时产量 (件)", style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sopCard(SOP sop) {
    Color iconColor = sop.type == "视频" ? Colors.red : Colors.blue;
    IconData icon = sop.type == "视频" ? Iconsax.video : Iconsax.document;

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor),
              margin: EdgeInsets.only(right: 16),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(sop.title, style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  )),
                  SizedBox(height: 4),
                  Text("ID: ${sop.id} | ${sop.duration}", style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  )),
                ],
              ),
            ),
            Icon(Iconsax.arrow_right_3, size: 24, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  void _recordSOP() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Iconsax.video, color: Colors.red),
            SizedBox(width: 10),
            Text("录制SOP指南"),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("录制标准作业程序视频指南", textAlign: TextAlign.center),
            SizedBox(height: 20),
            Container(
              height: 160,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Iconsax.video_circle, size: 48, color: Colors.grey),
                    SizedBox(height: 10),
                    Text("开始录制", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                labelText: "SOP标题",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("取消"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("SOP录制已开始"))
              );
            },
            child: Text("开始录制"),
          ),
        ],
      ),
    );
  }
}