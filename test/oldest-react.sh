#!/bin/sh
# Renders the packed build on the oldest React the peer range allows, through both require and import.
# Every other test runs on the current React.
set -eu
react=${1:-18.0.0}
tarball=$(pwd)/.pack/pkg.tgz
cd "$(mktemp -d)"
npm install --silent --no-audit --no-fund "react@$react" "react-dom@$react" "$tarball"
render="
const html = renderToString(React.createElement(Model, { data: [{ name: 'Bench Press', muscles: ['chest'] }], onClick() {} }));
if (!html.includes('role=\"button\"')) throw new Error('no muscle buttons in the output');
"
node -e "
const React = require('react');
const { renderToString } = require('react-dom/server');
const Model = require('react-body-highlighter').default;
$render
console.log('require: rendered on React ' + React.version);
"
node --input-type=module -e "
import React from 'react';
import { renderToString } from 'react-dom/server';
import Model from 'react-body-highlighter';
$render
console.log('import: rendered on React ' + React.version);
"
