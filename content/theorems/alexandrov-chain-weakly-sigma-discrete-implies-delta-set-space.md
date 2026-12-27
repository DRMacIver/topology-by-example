---
name: "Weakly σ-discrete Alexandrov chains are $\\Delta$-spaces"
kind: implication
hypotheses: [t0, hereditarily-connected, alexandrov, weakly-sigma-discrete]
conclusion: delta-set-space
status: lean
lean: TopologyByExample.ChainSpace.delta_of_weaklySigmaDiscrete
---
## Statement

Let $X$ be a [$T_0$](../properties/t0.md),
[hereditarily connected](../properties/hereditarily-connected.md),
[Alexandrov](../properties/alexandrov.md) space. If $X$ is
[weakly σ-discrete](../properties/weakly-sigma-discrete.md),
then $X$ is a [$\Delta$-space](../properties/delta-set-space.md).

## Proof

The hypotheses give [finite point closures](alexandrov-chain-weakly-sigma-discrete-finite-closures.md).
In an Alexandrov space this [suffices for the $\Delta$ property](alexandrov-finite-closures-delta-set-space.md). $\blacksquare$
