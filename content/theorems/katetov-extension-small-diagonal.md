---
name: A small diagonal reflected by the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~result.small-diagonal, arg1.small-diagonal]
status: lean
lean: TopologyByExample.KatetovExtension.reflect_smallDiagonal
---
## Statement

If the [Katětov extension](../operators/katetov-extension.md) of $X$
has a [small diagonal](../properties/small-diagonal.md), then so
does $X$.

## Proof

An uncountable set of pairs of distinct points of $X$ remains
such a set in the square of the extension. Take an uncountable
subset whose closure there misses the diagonal. Its closure in the
[embedded](katetov-extension-embedding.md) square $X^2$ still misses
the diagonal of $X$. $\blacksquare$
