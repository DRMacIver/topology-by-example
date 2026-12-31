---
name: 'σ-compactness from the Menger game in almost hereditarily Lindelöf paracompact spaces'
kind: implication
hypotheses: [almost-hereditarily-lindelof, paracompact, strategically-menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.AlmostLindelofGames.sigma_of_paracompact
---
## Statement

Every [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md)
[paracompact](../properties/paracompact.md)
[strategically Menger](../properties/strategically-menger.md) space
is [σ-compact](../properties/sigma-compact.md).

## Proof

After each finite history $s$, take the intersection $K_s$ of all the
closures of unions of responses of a winning strategy. Since each
response is a finite part of the open cover played, $K_s$ is
[compact](paracompact-compact-finite-closures.md).

Use the [countable tree argument for compact covers](almost-hl-paracompact-k-menger-game.md)
with all open covers as moves. At each node, the closures of the
exteriors of countably many responses cover $X\setminus K_s$.
A point outside all the $K_s$ on this tree would let us choose a
play in which that point is never covered. Hence the countably many
compact sets $K_s$ cover the space. $\blacksquare$
