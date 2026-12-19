---
name: $k$-Menger $W$-spaces are hemicompact
kind: implication
hypotheses: [w-space, k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.wSpace_kMenger_iff
lean_proof: TopologyByExample.CoverGames.wSpace_kMenger_iff.mp h2
---
## Statement

Every [$k$-Menger](../properties/k-menger.md)
[$W$-space](../properties/w-space.md) is
[hemicompact](../properties/hemicompact.md).

## Proof

At each point $x$ the neighbourhood player can force the replies to
converge to $x$. In particular the replies meet every open neighbourhood
of the compact set $\{x\}$. Apply the [compact-target criterion](compact-neighbourhood-game-hemicompact.md).
$\blacksquare$
