package club.icecream.plugins.clipboard;

import com.getcapacitor.JSObject;
import com.getcapacitor.annotation.CapacitorPlugin;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;

@CapacitorPlugin(name = "DeliciousClipboard")
public class DeliciousClipboard extends Plugin {

    @PluginMethod
    public void inspect(PluginCall call) {
        JSObject ret = new JSObject();
		ret.put("value", "unknown");
		call.resolve(ret);
    }
}
