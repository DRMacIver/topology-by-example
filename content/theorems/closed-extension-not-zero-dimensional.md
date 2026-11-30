---
name: The closed extension of a nonempty space is not zero-dimensional
kind: transfer
operator: closed-extension
clauses:
  - [~result.zero-dimensional]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_zeroDimensionalSpace
---
## Statement

If $X$ is nonempty, then $X^+$ is not
[zero-dimensional](../properties/zero-dimensional.md).

## Proof

Suppose that $X^+$ is zero-dimensional. It is
[connected](closed-extension-path-connected.md), so it is indiscrete, by the theorem
that [connected, zero-dimensional spaces are indiscrete](connected-zero-dimensional-implies-indiscrete.md).
But $\{p\}$ is open, it is nonempty, and it is not the whole space, since $X$ is
nonempty. $\blacksquare$

The condition is needed: the closed extension of the empty space is the one-point
space $\{p\}$, which is zero-dimensional.
