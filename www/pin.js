var exec = require('cordova/exec');

module.exports = {

    prompt: function (message, resultCallback, title, buttonLabels) {
        var hasLabels = buttonLabels && buttonLabels.length > 0;
        exec(resultCallback, null, 'PinDialog', 'prompt', [
            message || 'Message',
            title || 'Title',
            hasLabels ? buttonLabels : ['OK', 'Cancel']
        ]);
    }

};
