---
name: 'Proper projection to the starting point'
status: lean
lean: TopologyByExample.isProperMap_snd_quadraticFilledJuliaGraph
order: 2
---
## Statement

The map $\mathcal K\to\mathbb C$, $(c,z)\mapsto z$ is proper.

## Proof

Use the [parameter bound](../../../families/filled-quadratic-julia-sets/results/parameter-bound.md)
$|c|\le\max(8,2|z|^2)$. The inverse image of a compact set is bounded and
[closed](../locally-compact.md) in $\mathbb C^2$, hence compact. As for
the [first projection](parameter.md), this proves properness. $\blacksquare$
