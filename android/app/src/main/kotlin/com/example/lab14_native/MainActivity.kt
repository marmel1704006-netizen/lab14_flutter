package com.example.lab14_native

import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

class MainActivity: FlutterActivity() {

    private val CHANNEL = "com.example.lab14/date"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
                call, result ->
            if (call.method == "getDate") {

                val date = getCurrentDate()
                if (date != null) {
                    result.success(date)
                } else {
                    result.error("UNAVAILABLE", "Date not available.", null)
                }
            } else {
                result.notImplemented()
            }
        }
    }

    private fun getCurrentDate(): String {

        val sdf = SimpleDateFormat("dd.MM.yyyy", Locale.getDefault())
        return sdf.format(Date())
    }
}