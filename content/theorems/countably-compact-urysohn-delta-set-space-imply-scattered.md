---
name: "Countably compact Urysohn $\\Delta$-spaces are scattered"
kind: implication
hypotheses: [countably-compact, urysohn, delta-set-space]
conclusion: scattered
status: lean
lean: TopologyByExample.DeltaSetSpace.scattered
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[Urysohn](../properties/urysohn.md) [$\Delta$-space](../properties/delta-set-space.md) is
[scattered](../properties/scattered.md).

## Proof

Otherwise take the closure of a nonempty subspace without
isolated points. This is a nonempty perfect set. Every nonempty
perfect set $F$ has two disjoint nonempty perfect subsets.
Indeed, choose two distinct points in $F$ and open neighbourhoods
with disjoint closures. Intersect each neighbourhood with $F$ and
take the closures of the intersections. Each intersection was
relatively open in $F$ and had no isolated points, so its closure
is perfect.

Repeating this splitting yields a binary tree of nonempty closed
sets with disjoint siblings. Distinct branches separate where
they first diverge and therefore have disjoint intersections.
This contradicts the [binary tree obstruction](delta-set-space-no-binary-tree.md). $\blacksquare$
