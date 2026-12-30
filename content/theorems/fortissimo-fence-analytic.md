---
name: A fan of fences with Fortissimo endpoints is K-analytic exactly when it has countably many labels
kind: general
concerns: {properties: [k-analytic, countable]}
status: lean
lean: TopologyByExample.FortissimoFence.analytic_iff
---
## Statement

The [fan of fences](fortissimo-fence.md) is [K-analytic](../properties/k-analytic.md) exactly when the set of labels is countable.

## Proof

The endpoints form a closed copy of the Fortissimo space on $I$.
The last condition on open sets gives continuity of the endpoint
inclusion, and every open set of endpoints extends to an open set
by adjoining all finite levels.

K-analyticity [passes to closed subspaces](k-analytic-closed-subspaces.md).
Every countable subset of the endpoint space is closed, so K-analyticity
would make it [countable](k-analytic-countable-sets-closed-implies-countable.md).
Conversely, for countably many labels the whole fan is countable,
hence [σ-compact](countable-implies-sigma-compact.md) and
[K-analytic](sigma-compact-implies-k-analytic.md). $\blacksquare$
