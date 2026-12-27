---
name: 'Weak compact-boundedness of a disjoint sum'
kind: transfer
operator: sum
rule: iff-all
property: weakly-compact-bounded
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [weakly compact-bounded](../properties/weakly-compact-bounded.md)
if and only if both summands are.

## Proof

*From the summands to the sum.* Infinitely many terms of the given
sequence of nonempty open sets meet a fixed summand. Intersect these
terms with that summand and take a compact set meeting infinitely many
of the intersections. It is still compact in the sum.

*From the sum to the summands.* The empty space satisfies the condition
vacuously. Each nonempty summand is a [continuous image](weakly-compact-bounded-dense-images.md)
of the sum by collapsing the other to one point. $\blacksquare$
