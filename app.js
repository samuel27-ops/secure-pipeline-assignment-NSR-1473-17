const { exec } = require('child_process');
const _ = require('lodash');

function ping(host, callback) {
  exec('ping -c 1 ' + _.trim(host), callback);
}

module.exports = ping;
