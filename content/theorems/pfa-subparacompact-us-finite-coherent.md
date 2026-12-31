---
name: 'Coherence of finite-dimensional subparacompact spaces with unique sequential limits under PFA'
kind: implication
hypotheses: [subparacompact, unique-sequential-limits, countable-tightness, finite-dimensional]
conclusion: coherent
status: lean
axioms: [pfa, continuum-aleph-two]
lean: TopologyByExample.CompactGDelta.coherent_finite
lean_proof: "TopologyByExample.CompactGDelta.coherent_finite (TopologyByExample.SetTheory.PFAFor.base a1) a2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
Every [subparacompact](../properties/subparacompact.md)
[finite-dimensional](../properties/finite-dimensional.md) space
with [unique sequential limits](../properties/unique-sequential-limits.md)
and [countable tightness](../properties/countable-tightness.md)
is [coherent](../properties/coherent.md).

## Proof

Uniqueness for constant sequences makes the space
[$T_1$](unique-sequential-limits-implies-t1.md). Finite dimension and
countable tightness now give
[sequential compactness of every compact subset](pfa-finite-compact-subsequences.md).
Apply the [compact intersection criterion](subparacompact-us-compact-sequences-coherent.md).
$\blacksquare$
