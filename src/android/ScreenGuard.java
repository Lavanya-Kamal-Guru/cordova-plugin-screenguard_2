package com.screenguard;

import android.view.WindowManager;

import org.apache.cordova.CallbackContext;
import org.apache.cordova.CordovaPlugin;
import org.apache.cordova.PluginResult;
import org.json.JSONArray;

public class ScreenGuard extends CordovaPlugin {

    private boolean enabled = false;

    @Override
    public boolean execute(String action, JSONArray args, final CallbackContext cb) {
        switch (action) {
            case "enable":
                cordova.getActivity().runOnUiThread(() -> {
                    cordova.getActivity().getWindow().setFlags(
                        WindowManager.LayoutParams.FLAG_SECURE,
                        WindowManager.LayoutParams.FLAG_SECURE);
                    enabled = true;
                    cb.success();
                });
                return true;
            case "disable":
                cordova.getActivity().runOnUiThread(() -> {
                    cordova.getActivity().getWindow()
                        .clearFlags(WindowManager.LayoutParams.FLAG_SECURE);
                    enabled = false;
                    cb.success();
                });
                return true;
            case "isEnabled":
                cb.sendPluginResult(new PluginResult(PluginResult.Status.OK, enabled));
                return true;
            default:
                return false;
        }
    }
}
