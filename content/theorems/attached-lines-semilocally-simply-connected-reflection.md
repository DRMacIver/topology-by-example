---
name: 'The base of a space with attached lines inherits semilocal simple connectedness'
kind: transfer
operator: attached-lines
clauses:
  - [~result.semilocally-simply-connected, arg1.semilocally-simply-connected]
status: lean
lean: TopologyByExample.AttachedLines.semiSimple
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
is [semilocally simply connected](../properties/semilocally-simply-connected.md), then so is $X$.

## Proof

Let $i$ and $r$ be the [zero section and projection](attached-lines-zero-section.md).
For $x\in X$ choose a neighbourhood $U$ of $i(x)$ in which every
loop based there contracts in $L(X)$. A loop at $x$ in $i^{-1}(U)$
maps into $U$ under $i$. Composing its contraction with $r$ gives
a contraction of the original loop in $X$. $\blacksquare$
