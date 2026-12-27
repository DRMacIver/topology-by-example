---
name: 'Disconnected targets with paths on the ranked ideal space'
aliases: ['$C_p(X,\mathbb Z\times\mathbb R)$ on the ranked ideal space']
family: ranked-ideal-functions
hypothesis: [disconnected, moves]
hypothesis_phrase: '$G$ is disconnected and admits a nonconstant path'
order: 3
witness:
  G: 'TopologyByExample.IdealPoint.Ranked.Mixed'
witness_proofs:
  disconnected: TopologyByExample.IdealPoint.Ranked.mixed_not_connected
  moves: TopologyByExample.IdealPoint.Ranked.mixed_nonconstant
example: 'the product group $G=\mathbb Z\times\mathbb R$'
example_name: '$C_p(X,\mathbb Z\times\mathbb R)$ on the ranked ideal space'
construction: base
lean:
  module: TopologyByExample.Spaces.IdealPointFunctionStudy
forms:
  subject: 'a pointwise function group on the ranked ideal space with a disconnected target admitting a nonconstant path'
---
## Definition

Take a disconnected separable metrizable group admitting a nonconstant
path as target in the [pointwise function group](../../families/ranked-ideal-functions/index.md)
on the [ranked ideal space](../ranked-ideal-point/index.md) $X$.
For example, take the product of the discrete integers and the real line.

## Description

The function space itself has
[nonconstant paths](../../families/ranked-ideal-functions/values/not-totally-path-disconnected.md)
but is [not locally connected](../../families/ranked-ideal-functions/values/not-locally-connected.md).
For the product target the functions
[split into two coordinates](../../families/ranked-ideal-functions/results/products.md).
A path keeps the integer coordinate fixed, while its real
coordinate can vary in a contractible space. In particular
[every loop contracts](semilocally-simply-connected.md).
