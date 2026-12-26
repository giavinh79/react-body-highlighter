#!/bin/sh
# Renders the packed build on the oldest React the peer range allows. Every other test runs on the current React.
set -eu
react=${1:-16.14.0}
tarball=$(pwd)/.pack/pkg.tgz
cd "$(mktemp -d)"
npm install --silent --no-audit --no-fund "react@$react" "react-dom@$react" "$tarball"
node -e "
const React = require('react');
const { renderToString } = require('react-dom/server');
const Model = require('react-body-highlighter').default;
const html = renderToString(React.createElement(Model, { data: [{ name: 'Bench Press', muscles: ['chest'] }], onClick() {} }));
if (!html.includes('role=\"button\"')) throw new Error('no muscle buttons in the output');
console.log('rendered on React ' + React.version);
"
