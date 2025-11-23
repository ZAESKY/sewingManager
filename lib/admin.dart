import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'main.dart';
class AdminHomePage extends StatefulWidget {
  @override
  _AdminHomePageState createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {
  List<Machine> machines = [
    Machine(id: "M001", online: true, serial: "SN-789456", operator: "张小明", duration: "5小时32分"),
    Machine(id: "M002", online: true, serial: "SN-789457", operator: "李华", duration: "3小时15分"),
    Machine(id: "M003", online: false, serial: "SN-789458", operator: "王芳", duration: "0小时"),
    Machine(id: "M004", online: true, serial: "SN-789459", operator: "刘伟", duration: "2小时48分"),
    Machine(id: "M005", online: true, serial: "SN-789460", operator: "陈东", duration: "6小时10分"),
  ];

  List<ProductionTask> pendingTasks = [
    ProductionTask(id: "T001", status: "待分配", operator: "未分配", machine: "未分配"),
    ProductionTask(id: "T002", status: "待分配", operator: "未分配", machine: "未分配"),
    ProductionTask(id: "T003", status: "待分配", operator: "未分配", machine: "未分配"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('管理员面板', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Iconsax.notification),
            onPressed: () {},
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showTaskAssignmentDialog(context),
        child: Icon(Icons.add_task),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("生产总览", style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                fontWeight: FontWeight.bold
            )),
            SizedBox(height: 16),
            _buildStatisticsCards(),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("机器列表", style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.bold
                )),
                TextButton(
                  onPressed: () {},
                  child: Text("查看全部"),
                )
              ],
            ),
            ...machines.map((machine) => _machineCard(machine)),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("待分配任务", style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.bold
                )),
                TextButton(
                  onPressed: () {},
                  child: Text("全部任务"),
                )
              ],
            ),
            ...pendingTasks.map((task) => _taskCard(task)),
            SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildStatisticsCards() {
    return SizedBox(
      height: 150,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _statCard("总产量", "6,850", "件", Iconsax.shopping_bag, Color(0xFF6F35A5)),
          SizedBox(width: 16),
          _statCard("在线机器", "4", "台", Iconsax.cpu, Color(0xFF2575FC)),
          SizedBox(width: 16),
          _statCard("良品率", "98.2", "%", Iconsax.chart_1, Color(0xFF0BA360)),
          SizedBox(width: 16),
          _statCard("返工率", "1.8", "%", Iconsax.refresh, Color(0xFFFF6363)),
        ],
      ),
    );
  }

  Widget _statCard(String title, String value, String unit, IconData icon, Color color) {
    return Container(
      width: 160,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color),
              ),
              Text(unit, style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              )),
            ],
          ),
          SizedBox(height: 10),
          Text(title, style: TextStyle(
            color: Colors.grey,
            fontSize: 14,
          )),
          SizedBox(height: 5),
          Text(value, style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          )),
        ],
      ),
    );
  }

  Widget _machineCard(Machine machine) {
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
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: machine.online ? Colors.green : Colors.grey,
              ),
              margin: EdgeInsets.only(right: 16),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(machine.id, style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  )),
                  SizedBox(height: 4),
                  Text("序列号: ${machine.serial}", style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  )),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(machine.operator, style: TextStyle(
                  fontWeight: FontWeight.bold,
                )),
                SizedBox(height: 4),
                Text(machine.duration, style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                )),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _taskCard(ProductionTask task) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      color: task.status == "待分配" ? Colors.orange[50] : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Iconsax.task, color: Colors.blueAccent),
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
                  Text("状态: ${task.status}", style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  )),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(task.operator, style: TextStyle(
                  fontWeight: FontWeight.bold,
                )),
                SizedBox(height: 4),
                Text(task.machine, style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                )),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showTaskAssignmentDialog(BuildContext context) {
    List<String> operators = ["张小明", "李华", "王芳", "刘伟", "陈东"];
    List<String> machinesArr = machines.where((m) => m.online).map((m) => m.id).toList();

    String? selectedOperator;
    String? selectedMachine;
    String? selectedTask = pendingTasks.isNotEmpty ? pendingTasks[0].id : null;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("分配任务", textAlign: TextAlign.center),
        content: Container(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: selectedTask,
                decoration: InputDecoration(
                  labelText: "选择任务",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: pendingTasks.map((task) =>
                    DropdownMenuItem(
                        value: task.id,
                        child: Text("任务ID: ${task.id}")
                    )
                ).toList(),
                onChanged: (value) => selectedTask = value,
              ),
              SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: selectedOperator,
                decoration: InputDecoration(
                  labelText: "选择操作工",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: operators.map((op) =>
                    DropdownMenuItem(
                        value: op,
                        child: Text(op)
                    )
                ).toList(),
                onChanged: (value) => selectedOperator = value,
              ),
              SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: selectedMachine,
                decoration: InputDecoration(
                  labelText: "选择机器",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: machinesArr.map((machine) =>
                    DropdownMenuItem(
                        value: machine,
                        child: Text(machine)
                    )
                ).toList(),
                onChanged: (value) => selectedMachine = value,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("取消"),
          ),
          ElevatedButton(
            onPressed: () {
              if (selectedTask != null && selectedOperator != null && selectedMachine != null) {
                setState(() {
                  int index = pendingTasks.indexWhere((t) => t.id == selectedTask);
                  if (index != -1) {
                    pendingTasks[index] = ProductionTask(
                      id: selectedTask!,
                      status: "已分配",
                      operator: selectedOperator!,
                      machine: selectedMachine!,
                    );
                  }
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("任务 $selectedTask 已分配给 $selectedOperator"))
                );
              }
            },
            child: Text("分配"),
          ),
        ],
      ),
    );
  }
}