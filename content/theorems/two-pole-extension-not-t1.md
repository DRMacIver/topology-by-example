---
name: The two-pole extension of a nonempty space is not T₁
kind: transfer
operator: two-pole-extension
clauses:
  - [~result.t1]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.TwoPoleExtension.not_t1Space
---
## Statement

If $X$ is nonempty, then its [two-pole extension](../operators/two-pole-extension.md)
$S(X)$ is not [T₁](../properties/t1.md).

## Proof

Choose $x \in X$, which is possible since $X$ is nonempty. Every open set containing a
pole contains $x$, so $\{x\}$ is not closed in $S(X)$. $\blacksquare$

The nonemptiness condition is needed: the two-pole extension of the empty space is the
two-point discrete space, which is T₁.
