// calculator.test.js - Test suite for calculator

const { add, subtract, multiply, divide } = require('./calculator');

describe('Calculator Tests', () => {

  test('adds two positive numbers', () => {
    expect(add(2, 3)).toBe(5);
  });

  test('adds negative numbers', () => {
    expect(add(-1, -2)).toBe(-3);
  });

  test('adds zero', () => {
    expect(add(5, 0)).toBe(5);
  });

  test('subtracts two numbers', () => {
    expect(subtract(10, 4)).toBe(6);
  });

  test('multiplies two numbers', () => {
    expect(multiply(3, 4)).toBe(12);
  });

  test('divides two numbers', () => {
    expect(divide(10, 2)).toBe(5);
  });

  test('throws error on divide by zero', () => {
    expect(() => divide(5, 0)).toThrow('Cannot divide by zero');
  });

});
