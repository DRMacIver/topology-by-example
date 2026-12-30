---
name: 'The ordered pair extension of a space has a σ-locally finite network if and only if the space does'
kind: general
concerns: {properties: [sigma-locally-finite-network]}
status: lean
lean: TopologyByExample.OrderedCantorPairs.Extension.network_iff
---
## Statement

The [ordered pair extension](ordered-pair-extension.md) of a space $X$ has a [σ-locally finite network](../properties/sigma-locally-finite-network.md) if and only if $X$ does.

## Proof

A network on the extension restricts to one on $X$, with local finiteness preserved.

Conversely, take a σ-locally finite network on $X$ and adjoin the singletons of the new points as one extra layer. The extra layer is locally finite since the old part is open and each new point has a neighbourhood containing no other new point.

The old layers remain locally finite at old points, since $X$ is open in the extension. For an old layer and a new point $p_{ab}$ choose open neighbourhoods of $a$ and $b$ in $X$ meeting only finitely many sets of that layer. Their union together with $p_{ab}$ is an open neighbourhood meeting only finitely many sets of the layer. $\blacksquare$
