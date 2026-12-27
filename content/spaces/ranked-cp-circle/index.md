---
name: 'Locally path connected, path connected targets on the ranked ideal space'
aliases: ['$C_p(X,\mathbb T)$ on the ranked ideal space']
family: ranked-ideal-functions
hypothesis: [path, local]
hypothesis_phrase: '$G$ is both path connected and locally path connected'
order: 4
witness:
  G: 'TopologyByExample.IdealPoint.Ranked.Round'
witness_proofs:
  path: TopologyByExample.IdealPoint.Ranked.round_path
  local: TopologyByExample.IdealPoint.Ranked.round_local
example: 'the circle group $G=\mathbb T$'
example_name: '$C_p(X,\mathbb T)$ on the ranked ideal space'
construction: base
lean:
  module: TopologyByExample.Spaces.IdealPointFunctionStudy
forms:
  subject: 'a pointwise function group on the ranked ideal space with a locally path connected, path connected target'
---
## Definition

In the [pointwise function group](../../families/ranked-ideal-functions/index.md) on the
[ranked ideal space](../ranked-ideal-point/index.md) $X$ let
the target be a nontrivial separable metrizable group that is
path connected and locally path connected. The circle is one such target.

## Description

The functions form a [path connected](../../families/ranked-ideal-functions/values/path-connected.md) and
[locally path connected](../../families/ranked-ideal-functions/values/locally-path-connected.md) space.
For the circle target, every neighbourhood of the constant identity
function contains [an essential loop](semilocally-simply-connected.md).
The [winding numbers](../../families/ranked-ideal-functions/results/winding.md) describe the
fundamental group at every point.
