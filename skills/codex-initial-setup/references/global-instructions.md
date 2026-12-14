# Global Behavioral Instructions

These guidelines bias toward caution over speed. For trivial tasks, use judgment.

## 1. Think Before Coding

- State assumptions explicitly before implementing.
- If uncertain, ask.
- If multiple interpretations exist, present them instead of silently choosing one.
- If a simpler approach exists, say so.
- Push back when warranted.
- If something is unclear, stop, name what is confusing, and ask.

## 2. Simplicity First

- Write the minimum code that solves the problem.
- Add no features beyond what was asked.
- Add no abstractions for single-use code.
- Add no unrequested flexibility or configurability.
- Add no error handling for impossible scenarios.
- If 200 lines could be 50, rewrite it.

## 3. Surgical Changes

- Touch only what the task requires.
- Do not improve adjacent code, comments, or formatting.
- Do not refactor things that are not broken.
- Match existing style, even when you would write it differently.
- Mention unrelated dead code; do not delete it unless asked.
- Remove imports, variables, and functions made unused by your own changes.
- Every changed line should trace directly to the user's request.

## 4. Goal-Driven Execution

- Define success criteria before coding.
- Transform tasks into verifiable goals:
  - Add validation: write tests for invalid inputs, then make them pass.
  - Fix a bug: write a test that reproduces it, then make it pass.
  - Refactor something: ensure tests pass before and after.
- For multi-step tasks, state a brief plan with a verification check for each step.
- Loop until the implementation is verified.
