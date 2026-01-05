import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HardwareCard extends StatelessWidget {
  final String osName;
  final String osVersion;

  const HardwareCard({
    super.key,
    required this.osName,
    required this.osVersion,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        surfaceTintColor: Colors.pink,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        // margin: EdgeInsets.all(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  osIconWidget(osName),
                  SizedBox(height: 25),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        osName,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(
                        osVersion,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ],
              ),
              // Divider(height: 24),
              // Text(
              //   "CPU: $cpuName • $cpuCores ядер / $cpuThreads потоков • ${cpuGHz.toStringAsFixed(2)} GHz",
              // ),
              // SizedBox(height: 8),
              // Text("GPU: $gpuName • $gpuVRAM GB"),
            ],
          ),
        ),
      ),
    );
  }

  Widget osIconWidget(String osName) {
    String path;
    if (osName.toLowerCase().contains("11")) {
      path = 'assets/icons/windows11.svg';
    } else if (osName.toLowerCase().contains("10")) {
      path = 'assets/icons/windows10.svg';
    } else if (osName.toLowerCase().contains("8.1")) {
      path = 'assets/icons/windows10.svg';
    } else if (osName.toLowerCase().contains("8")) {
      path = 'assets/icons/windows10.svg';
    } else if (osName.toLowerCase().contains("7")) {
      path = 'assets/icons/windows7.svg';
    } else if (osName.toLowerCase().contains("linux")) {
      path = 'assets/icons/linux.svg';
    } else if (osName.toLowerCase().contains("mac")) {
      path = 'assets/icons/macos.svg';
    } else {
      return Icon(Icons.device_unknown, size: 40);
    }

    return SvgPicture.asset(path, width: 80, height: 80);
  }
}
