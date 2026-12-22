const dns = require('dns');
const _ = require('lodash');

// Resolve a hostname without passing user input to a shell
function lookup(host, callback) {
  dns.lookup(_.trim(host), callback);
}

module.exports = lookup;
