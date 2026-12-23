package ge.grammar.app;
import android.app.Activity;
import android.os.Bundle;
import android.webkit.*;
public class Main extends Activity {
  private WebView w;
  @Override public void onCreate(Bundle b) {
    super.onCreate(b);
    w = new WebView(this);
    w.getSettings().setJavaScriptEnabled(true);
    w.getSettings().setDomStorageEnabled(true);
    w.setWebViewClient(new WebViewClient());
    setContentView(w);
    w.loadUrl("file:///android_asset/index.html");
  }
  @Override public void onBackPressed() {
    w.evaluateJavascript("(function(){if(document.getElementById('home').classList.contains('hide')){showHome();return true}return false})()",
      new ValueCallback<String>() { public void onReceiveValue(String v) { if (!"true".equals(v)) finish(); } });
  }
}
