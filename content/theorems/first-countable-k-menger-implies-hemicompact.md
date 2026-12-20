---
name: First-countable $k$-Menger spaces are hemicompact
kind: implication
hypotheses: [first-countable, k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.firstCountable_kMenger_iff
lean_proof: TopologyByExample.CoverGames.firstCountable_kMenger_iff.mp h2
---
## Statement

Every [first-countable](../properties/first-countable.md)
[$k$-Menger](../properties/k-menger.md) space is
[hemicompact](../properties/hemicompact.md).

## Proof

Every singleton is compact and has a countable outer base by first
countability. Apply the [criterion for spaces of pointwise countable type](pointwise-countable-type-k-menger-hemicompact.md).
$\blacksquare$
