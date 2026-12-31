---
name: 'Coherence of countable-dimensional subparacompact spaces with unique sequential limits under PFA'
kind: implication
hypotheses: [subparacompact, unique-sequential-limits, countable-tightness, countable-dimensional]
conclusion: coherent
status: lean
axioms: [pfa, continuum-aleph-two]
lean: TopologyByExample.CompactGDelta.coherent_dimensional
lean_proof: "TopologyByExample.CompactGDelta.coherent_dimensional (TopologyByExample.SetTheory.PFAFor.base a1) a2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
Every [subparacompact](../properties/subparacompact.md)
[countable-dimensional](../properties/countable-dimensional.md) space
with [unique sequential limits](../properties/unique-sequential-limits.md)
and [countable tightness](../properties/countable-tightness.md)
is [coherent](../properties/coherent.md).

## Proof

Countable dimension and countable tightness give
[sequential compactness of every compact subset](pfa-dimensional-compact-subsequences.md).
Apply the [compact intersection criterion](subparacompact-us-compact-sequences-coherent.md).
$\blacksquare$
