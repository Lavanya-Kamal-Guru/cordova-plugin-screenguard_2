var exec = require('cordova/exec');
var SVC = 'ScreenGuard';

module.exports = {
  // Turn protection on (call when a sensitive screen opens)
  enable: function (success, error) { exec(success, error, SVC, 'enable', []); },
  // Turn protection off (call when leaving the sensitive screen)
  disable: function (success, error) { exec(success, error, SVC, 'disable', []); },
  // Resolves with true/false
  isEnabled: function (success, error) { exec(success, error, SVC, 'isEnabled', []); }
};
