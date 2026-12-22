---
name: Compact coherent contractible Artinian spaces admit homotopy units
kind: implication
hypotheses: [artinian, compact, coherent, contractible]
conclusion: h-space
status: lean
lean: TopologyByExample.ArtinianSpace.unit_of_compact_coherent
---
## Statement

Every [compact](../properties/compact.md) [coherent](../properties/coherent.md)
[contractible](../properties/contractible.md)
[Artinian space](../properties/artinian.md) admits an
[H-space structure](../properties/h-space.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is still
[compact](kolmogorov-quotient-compact.md),
[coherent](kolmogorov-quotient-coherent.md),
[contractible](kolmogorov-quotient-contractible.md) and
[Artinian](kolmogorov-quotient-artinian.md). It has a
[finite deformation retract](artinian-compact-coherent-t0-finite-deformation.md)
detecting contractibility and the existence of homotopy units.
Being finite and contractible, this retract
[admits an H-space structure](finitely-many-open-sets-contractible-implies-h-space.md).
Thus the quotient admits one, and the structure
[lifts to the original space](kolmogorov-quotient-h-space.md).
$\blacksquare$
