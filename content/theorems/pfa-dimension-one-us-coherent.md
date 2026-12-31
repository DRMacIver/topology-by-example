---
name: Unique sequential limits give coherence in dimension at most one under PFA
kind: implication
hypotheses: [dim-at-most-one, unique-sequential-limits, countable-tightness]
conclusion: coherent
axioms: [pfa, continuum-aleph-two]
status: lean
lean: TopologyByExample.CompactGDelta.coherent_one
lean_proof: "TopologyByExample.CompactGDelta.coherent_one (TopologyByExample.SetTheory.PFAFor.base a1) a2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
Every space of [dimension at most one](../properties/dim-at-most-one.md)
with [unique sequential limits](../properties/unique-sequential-limits.md)
and [countable tightness](../properties/countable-tightness.md) is
[coherent](../properties/coherent.md).

## Proof

The space is [$T_1$](unique-sequential-limits-implies-t1.md).
By [finite dimension](pfa-finite-compact-subsequences.md), any two
compact subsets are sequentially compact. Their intersection is
[sequentially compact by uniqueness of limits](sequentially-compact-intersection-unique-limits.md)
and hence [countably compact](sequentially-compact-implies-countably-compact.md).
The [intersection theorem in dimension at most one](pfa-dimension-one-compact-intersection.md)
now gives compactness. $\blacksquare$
