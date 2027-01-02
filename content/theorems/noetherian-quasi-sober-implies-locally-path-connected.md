---
name: "Noetherian, Quasi-sober implies Locally path connected"
kind: implication
hypotheses: [noetherian, quasi-sober]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_noetherian_quasiSober
---
## Statement

Every [Noetherian](../properties/noetherian.md) [quasi-sober](../properties/quasi-sober.md) space is [locally path connected](../properties/locally-path-connected.md).

## Proof

A [Noetherian space has no infinite discrete subspace](noetherian-implies-no-infinite-discrete-subspace.md),
and a
[space with no infinite discrete subspace has only countably many regular open sets](no-infinite-discrete-subspace-implies-countable-regular-opens.md).
Every
[quasi-sober space with countably many regular open sets is locally path connected](countably-many-regular-open-sets-quasi-sober-imply-locally-path-connected.md).
$\blacksquare$
