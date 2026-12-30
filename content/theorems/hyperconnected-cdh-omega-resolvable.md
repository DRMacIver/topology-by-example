---
name: Resolving limit point compact hyperconnected CDH spaces of countable tightness
kind: implication
hypotheses: [countable-dense-homogeneous, hyperconnected, countable-tightness, limit-point-compact]
conclusion: omega-resolvable
conditions: [nontrivial]
status: lean
lean: TopologyByExample.ThinCDH.resolvable
---
## Statement

Suppose a [hyperconnected](../properties/hyperconnected.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space with at least two points is
[limit point compact](../properties/limit-point-compact.md) and
[countably tight](../properties/countable-tightness.md). Then
it is [$\omega$-resolvable](../properties/omega-resolvable.md).

## Proof

If there is a countable nonempty open set, it is dense by
hyperconnectedness. It has
[finite complement](countable-dense-open-finite-complement.md),
so the space is countable. But a
[countable CDH space is discrete](countable-countable-dense-homogeneous-implies-discrete.md),
contradicting hyperconnectedness and the size assumption. Thus the
[countable tightness criterion](countably-tight-uncountable-open-omega-resolvable.md)
applies. $\blacksquare$
