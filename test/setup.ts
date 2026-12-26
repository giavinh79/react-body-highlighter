import { afterEach, beforeEach, expect, rs } from '@rstest/core';
import * as matchers from '@testing-library/jest-dom/matchers';
import { cleanup } from '@testing-library/react';

expect.extend(matchers);

beforeEach(() => {
  rs.spyOn(console, 'error');
  rs.spyOn(console, 'warn');
});

afterEach(() => {
  // Rstest exposes no global afterEach, so Testing Library cannot register its own cleanup.
  cleanup();
  // A React warning or error logged during a test fails it.
  expect(console.error).not.toHaveBeenCalled();
  expect(console.warn).not.toHaveBeenCalled();
  rs.restoreAllMocks();
});
