import 'dart:ffi';
import 'dart:io';
import 'package:ffi/ffi.dart';

final _dylib = DynamicLibrary.open(
  Platform.isWindows ? 'HardwareOutput.dll' : '',
);

final _getCpuName = _dylib
    .lookupFunction<Pointer<Utf8> Function(), Pointer<Utf8> Function()>(
      "get_cpu_name",
    );
final _getCpuCores = _dylib.lookupFunction<Int32 Function(), int Function()>(
  'get_cpu_cores',
);
final _getCpuThreads = _dylib.lookupFunction<Int32 Function(), int Function()>(
  'get_cpu_threads',
);
final _getCpuGHz = _dylib.lookupFunction<Float Function(), double Function()>(
  'get_cpu_ghz',
);
final _getGpuName = _dylib
    .lookupFunction<Pointer<Utf8> Function(), Pointer<Utf8> Function()>(
      'get_gpu_name',
    );
final _getGpuVram = _dylib.lookupFunction<Uint64 Function(), int Function()>(
  'get_gpu_vram_mb',
);

final _getRamTotalMB = _dylib.lookupFunction<Uint64 Function(), int Function()>(
  'get_ram_total_mb',
);

final _getWifiName = _dylib
    .lookupFunction<
      Int32 Function(Pointer<Int8> name, Int32 size),
      int Function(Pointer<Int8> name, int size)
    >('get_wifi_name');

final _getEthernetName = _dylib
    .lookupFunction<
      Int32 Function(Pointer<Int8> name, Int32 size),
      int Function(Pointer<Int8> name, int size)
    >('get_ethernet_name');

final _getOsInfo = _dylib
    .lookupFunction<
      Void Function(
        Pointer<Int8> name,
        Int32 nameSize,
        Pointer<Int8> version,
        Int32 versionSize,
      ),
      void Function(
        Pointer<Int8> name,
        int nameSize,
        Pointer<Int8> version,
        int versionSize,
      )
    >('get_os_info');

String getCpuName() => _getCpuName().toDartString();
int getCpuCores() => _getCpuCores();
int getCpuThreads() => _getCpuThreads();
double getCpuGHz() => _getCpuGHz();
String getGpuName() => _getGpuName().toDartString();
int getGpuVramMB() => _getGpuVram();
int getRamTotalMB() => _getRamTotalMB();

Map<String, String> getOsInfo() {
  final nameBuffer = calloc<Int8>(128);
  final versionBuffer = calloc<Int8>(128);

  _getOsInfo(nameBuffer, 128, versionBuffer, 128);

  final name = nameBuffer.cast<Utf8>().toDartString();
  final version = versionBuffer.cast<Utf8>().toDartString();

  calloc.free(nameBuffer);
  calloc.free(versionBuffer);

  return {'name': name, 'version': version};
}

String getWifiName() {
  final buffer = calloc<Int8>(256);
  final result = _getWifiName(buffer, 256);
  final name = result == 1 ? buffer.cast<Utf8>().toDartString() : 'Not found';
  calloc.free(buffer);
  return name;
}

String getEthernetName() {
  final buffer = calloc<Int8>(256);
  final result = _getEthernetName(buffer, 256);
  final name = result == 1 ? buffer.cast<Utf8>().toDartString() : 'Not found';
  calloc.free(buffer);
  return name;
}
