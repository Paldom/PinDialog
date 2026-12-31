package hu.dpal.phonegap.plugins;

import org.apache.cordova.CallbackContext;
import org.apache.cordova.CordovaPlugin;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.text.InputType;
import android.view.WindowManager;
import android.widget.EditText;

public class PinDialog extends CordovaPlugin {

    /** The Android button for the first, second and third label. */
    private static final int[] BUTTONS = {
        DialogInterface.BUTTON_NEGATIVE, DialogInterface.BUTTON_NEUTRAL, DialogInterface.BUTTON_POSITIVE
    };

    @Override
    public boolean execute(String action, JSONArray args, final CallbackContext callbackContext) throws JSONException {
        if (!action.equals("prompt")) {
            return false;
        }

        final String message = args.getString(0);
        final String title = args.getString(1);
        final JSONArray labels = args.getJSONArray(2);

        cordova.getActivity().runOnUiThread(new Runnable() {
            @Override
            public void run() {
                prompt(message, title, labels, callbackContext);
            }
        });
        return true;
    }

    private void prompt(String message, String title, JSONArray labels, final CallbackContext callbackContext) {
        final EditText input = new EditText(cordova.getActivity());
        input.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_VARIATION_PASSWORD);

        AlertDialog dialog = new AlertDialog.Builder(cordova.getActivity())
            .setTitle(title)
            .setMessage(message)
            .setView(input)
            .setOnCancelListener(new DialogInterface.OnCancelListener() {
                @Override
                public void onCancel(DialogInterface dialog) {
                    sendAnswer(callbackContext, 0, input);
                }
            })
            .create();

        for (int i = 0; i < Math.min(labels.length(), BUTTONS.length); i++) {
            final int buttonIndex = i + 1;
            dialog.setButton(BUTTONS[i], labels.optString(i), new DialogInterface.OnClickListener() {
                @Override
                public void onClick(DialogInterface dialog, int which) {
                    sendAnswer(callbackContext, buttonIndex, input);
                }
            });
        }

        dialog.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_VISIBLE);
        dialog.show();
        input.requestFocus();
    }

    private static void sendAnswer(CallbackContext callbackContext, int buttonIndex, EditText input) {
        JSONObject answer = new JSONObject();
        try {
            answer.put("buttonIndex", buttonIndex);
            answer.put("input1", input.getText().toString());
        } catch (JSONException e) {
            throw new IllegalStateException(e); // put() only fails for a null key or a NaN
        }
        callbackContext.success(answer);
    }
}
