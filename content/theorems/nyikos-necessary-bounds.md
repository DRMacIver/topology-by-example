---
name: Necessary bounds for embeddings of small separable zero-dimensional spaces
kind: general
status: lean
lean: TopologyByExample.Nyikos.bounds_of_embeddings
concerns:
  properties: [zero-dimensional, separable, first-countable, regular-hausdorff, countably-compact]
---
## Statement

Suppose every [separable](../properties/separable.md),
[zero-dimensional](../properties/zero-dimensional.md),
[first countable](../properties/first-countable.md) Hausdorff space of
cardinality less than $\mathfrak c$ embeds in some
[regular Hausdorff](../properties/regular-hausdorff.md), first countable,
[countably compact](../properties/countably-compact.md) space. Then the
[bounding number](../axioms/bounding-number-aleph-one.md) $\mathfrak b$
and the [splitting number](../axioms/splitting-number-aleph-one.md)
$\mathfrak s$ both equal $\mathfrak c$.

## Proof

If $\mathfrak b<\mathfrak c$, the
[example from an unbounded family](nyikos-bounding-obstruction.md)
contradicts the hypothesis, even for Hausdorff targets without the
regularity requirement. If $\mathfrak s<\mathfrak c$, the
[example from a splitting family](nyikos-splitting-obstruction.md)
contradicts it for regular targets. The
[upper bounds by $\mathfrak c$](bounding-dominating-splitting-numbers.md)
give both equalities. $\blacksquare$
