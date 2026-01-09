import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:osinfo/hardware.dart';
import 'package:osinfo/theme/theme_provider.dart';
import 'package:osinfo/widgets/component_card.dart';
import 'package:osinfo/widgets/detail_row.dart';
import 'package:osinfo/widgets/hardware_card.dart';
import 'package:osinfo/widgets/usage_indicator.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const OSInfo(),
    ),
  );
}

class OSInfo extends StatelessWidget {
  const OSInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final currentTheme = context.watch<ThemeProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purpleAccent,
          brightness: Brightness.light,
        ),
        fontFamily: "Montserrat",
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purple,
          brightness: Brightness.dark,
        ),
        fontFamily: "Montserrat",
      ),
      themeMode: currentTheme.currentTheme,
      home: TestScreen(),
    );
  }
}

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final currentTheme = context.watch<ThemeProvider>();

    final os = getOsInfo();
    final ram = getRamTotalMB();
    final wifi = getWifiName();
    final ethernet = getEthernetName();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "OSInfo",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            onPressed: () => context.read<ThemeProvider>().toggleTheme(),
            icon: Icon(
              currentTheme.isDark
                  ? Icons.wb_sunny_rounded
                  : Icons.dark_mode_rounded,
            ),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: [
                Expanded(
                  child: Divider(
                    color: colorScheme.outline.withValues(alpha: 0.3),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    "OS",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: colorScheme.outline.withValues(alpha: 0.3),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          HardwareCard(osName: "${os["name"]}", osVersion: "${os["version"]}"),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: [
                Expanded(
                  child: Divider(
                    color: colorScheme.outline.withValues(alpha: 0.3),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    "CPU and GPU",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: colorScheme.outline.withValues(alpha: 0.3),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          componentPanel(
            context,
            iconWidget: cpuIcon(context, getCpuName()),
            title: "Processor",
            subtitle: getCpuName(),
            details:
                "${getCpuCores()} Cores • ${getCpuThreads()} Threads • ${getCpuGHz().toStringAsFixed(2)} Mhz base",
            color: colorScheme.primaryContainer,
          ),

          const SizedBox(height: 16),

          componentPanel(
            context,
            iconWidget: gpuIcon(getGpuName()),
            title: "Graphics Card",
            subtitle: getGpuName(),
            // details: "${getGpuVramMB()} MB GDDR6 • 3072 CUDA cores",
            details: "${getGpuVramMB()} MB",
            color: colorScheme.secondaryContainer,
          ),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: [
                Expanded(
                  child: Divider(
                    color: colorScheme.outline.withValues(alpha: 0.3),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    "System Details",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: colorScheme.outline.withValues(alpha: 0.3),
                  ),
                ),
              ],
            ),
          ),

          Column(
            children: [
              detailRow(
                icon: Icons.sd_storage_rounded,
                label: "RAM",
                // value: "32 GB DDR5",
                value: "$ram MB",
                color: colorScheme.primary,
              ),
              detailRow(
                icon: Icons.storage_rounded,
                label: "Storage",
                value: "1 TB NVMe SSD",
                color: colorScheme.primary,
              ),
              // _buildDetailRow(
              //   icon: Icons.desktop_windows_outlined,
              //   label: "Operating System",
              //   // value: "Windows 11 Pro",
              //   value: "${os["name"]} • ${os["version"]}",
              //   color: colorScheme.primary,
              // ),
              detailRow(
                icon: Icons.wifi_rounded,
                label: "Network",
                // value: "Wi-Fi 6E • 2.5 Gb Ethernet",
                value: "$wifi • $ethernet",
                color: colorScheme.primary,
              ),
              // _buildDetailRow(
              //   icon: Icons.power_outlined,
              //   label: "Power Supply",
              //   value: "750W 80+ Gold",
              //   color: colorScheme.primary,
              // ),
              // _buildDetailRow(
              //   icon: Icons.device_thermostat_outlined,
              //   label: "Cooling",
              //   value: "Liquid AIO 240mm",
              //   color: colorScheme.primary,
              // ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: [
                Expanded(
                  child: Divider(
                    color: colorScheme.outline.withValues(alpha: 0.3),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    "System Usage",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: colorScheme.outline.withValues(alpha: 0.3),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest.withValues(
                    alpha: 0.3,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Current Usage",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 16),
                    usageIndicator(
                      label: "CPU Usage",
                      value: "42%",
                      progress: 0.42,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: 12),
                    usageIndicator(
                      label: "GPU Usage",
                      value: "28%",
                      progress: 0.28,
                      color: colorScheme.secondary,
                    ),
                    const SizedBox(height: 12),
                    usageIndicator(
                      label: "Memory",
                      value: "16.2/32 GB",
                      progress: 0.51,
                      color: colorScheme.tertiary,
                    ),
                  ],
                ),
              ),

              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                    child: Container(
                      color: Colors.black.withValues(alpha: 0.15),
                    ),
                  ),
                ),
              ),

              Positioned.fill(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.build_rounded,
                        size: 40,
                        color: colorScheme.onSurface,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Under maintenance",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Feature in development",
                        style: TextStyle(
                          fontSize: 13,
                          color: colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),
        ],
      ),

      // bottomNavigationBar: Container(
      //   decoration: BoxDecoration(
      //     border: Border(
      //       top: BorderSide(
      //         color: colorScheme.outline.withValues(alpha: 0.1),
      //         width: 1,
      //       ),
      //     ),
      //   ),
      //   child: SafeArea(
      //     child: Padding(
      //       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      //       child: Row(
      //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //         children: [
      //           FilledButton.tonal(
      //             onPressed: () {
      //               final width = MediaQuery.of(context).size.width;
      //               final height = MediaQuery.of(context).size.height;

      //               debugPrint("Width: $width");
      //               debugPrint("Width: $height");
      //             },
      //             style: FilledButton.styleFrom(
      //               shape: RoundedRectangleBorder(
      //                 borderRadius: BorderRadius.circular(12),
      //               ),
      //             ),
      //             child: const Row(
      //               mainAxisSize: MainAxisSize.min,
      //               children: [
      //                 Icon(Icons.refresh, size: 20),
      //                 SizedBox(width: 8),
      //                 Text("Refresh"),
      //               ],
      //             ),
      //           ),
      //           FilledButton(
      //             onPressed: () {},
      //             style: FilledButton.styleFrom(
      //               shape: RoundedRectangleBorder(
      //                 borderRadius: BorderRadius.circular(12),
      //               ),
      //             ),
      //             child: const Row(
      //               mainAxisSize: MainAxisSize.min,
      //               children: [
      //                 Icon(Icons.settings, size: 20),
      //                 SizedBox(width: 8),
      //                 Text("Advanced"),
      //               ],
      //             ),
      //           ),
      //         ],
      //       ),
      //     ),
      //   ),
      // ),
    );
  }

  Widget cpuIcon(BuildContext context, String cpuName) {
    final currentTheme = context.watch<ThemeProvider>();

    if (cpuName.toLowerCase().contains("intel")) {
      return SvgPicture.asset('assets/icons/intel.svg', width: 50, height: 50);
    } else if (cpuName.toLowerCase().contains("amd")) {
      final icon = currentTheme.isDark
          ? 'assets/icons/amd_ryzen_black.svg'
          : 'assets/icons/amd_ryzen_white.svg';

      return SvgPicture.asset(icon, width: 50, height: 50);
    }
    return Icon(Icons.device_unknown, size: 50);
  }

  Widget gpuIcon(String gpuName) {
    if (gpuName.toLowerCase().contains("nvidia")) {
      return SvgPicture.asset('assets/icons/nvidia.svg', width: 50, height: 50);
    } else if (gpuName.toLowerCase().contains("rx")) {
      return SvgPicture.asset('assets/icons/amd_rx.svg', width: 50, height: 50);
    } else if (gpuName.toLowerCase().contains("amd") &&
        gpuName.toLowerCase().contains("graphics")) {
      return SvgPicture.asset(
        'assets/icons/amd_radeon_graphics.svg',
        width: 50,
        height: 50,
      );
    } else if (gpuName.toLowerCase().contains("intel") &&
        gpuName.toLowerCase().contains("graphics")) {
      return SvgPicture.asset('assets/icons/intel.svg', width: 50, height: 50);
    }
    return Icon(Icons.device_unknown, size: 50);
  }
}
