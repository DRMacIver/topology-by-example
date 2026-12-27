---
name: "Noetherian Alexandrov chains with the Scott topology are $\\Delta$-spaces"
kind: implication
hypotheses: [t0, hereditarily-connected, alexandrov, noetherian, scott]
conclusion: delta-set-space
status: lean
lean: TopologyByExample.ChainSpace.delta_of_noetherian_scott
---
## Statement

Let $X$ be a [$T_0$](../properties/t0.md),
[hereditarily connected](../properties/hereditarily-connected.md),
[Alexandrov](../properties/alexandrov.md) space. If $X$ is
[Noetherian](../properties/noetherian.md) and has the
[Scott topology](../properties/scott.md),
then $X$ is a [$\Delta$-space](../properties/delta-set-space.md).

## Proof

The hypotheses give [finite point closures](alexandrov-chain-noetherian-scott-finite-closures.md).
In an Alexandrov space this [suffices for the $\Delta$ property](alexandrov-finite-closures-delta-set-space.md). $\blacksquare$
