---
name: If $2^{\aleph_1}>\mathfrak c$, small countably compact normal Hausdorff F-spaces are finite
kind: implication
axioms: [~continuum-power-aleph-one]
hypotheses: [t2, normal, countably-compact, f-space, cardinality-at-most-c]
conclusion: finite
status: lean
lean: TopologyByExample.ExtremalTree.finite_of_power_ne
---
## Statement

Assume [$2^{\aleph_1}>\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Every [countably compact](../properties/countably-compact.md)
[normal](../properties/normal.md) Hausdorff [F-space](../properties/f-space.md)
of [size at most $\mathfrak c$](../properties/cardinality-at-most-c.md) is finite.

## Proof

An infinite such space has cardinality
[at least $2^{\aleph_1}$](countably-compact-normal-f-space-power-aleph-one.md),
contrary to the upper bound. $\blacksquare$
