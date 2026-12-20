---
name: Noetherian spaces have finitely many clopen sets
kind: general
concerns: {properties: [noetherian]}
status: lean
lean: TopologyByExample.IndependentProjection.finiteClopens_of_noetherian
---
## Statement

Every [Noetherian](../properties/noetherian.md) space has only finitely many
[clopen subsets](../glossary/clopen-set.md).

## Proof

A Noetherian space is [locally connected](noetherian-implies-locally-connected.md),
so its [components are open](locally-connected-implies-open-components.md).
By [compactness](noetherian-implies-compact.md) finitely many components cover
the space. Since the components are pairwise disjoint, these are all of them.
It follows that there are [only finitely many clopen sets](finite-components-finite-clopens.md).
$\blacksquare$
