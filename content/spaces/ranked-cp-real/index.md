---
name: 'Vector space targets on the ranked ideal space'
aliases: ['$C_p(X,\mathbb R)$ on the ranked ideal space']
family: ranked-ideal-functions
hypothesis: [vector]
hypothesis_phrase: '$G$ admits a compatible real topological vector space structure'
order: 2
witness:
  G: 'ℝ'
witness_proofs:
  vector: TopologyByExample.vectorTopology
example: 'the real line as target, $G=\mathbb R$'
example_name: '$C_p(X,\mathbb R)$ on the ranked ideal space'
construction: base
lean:
  module: TopologyByExample.Spaces.IdealPointFunctionStudy
forms:
  subject: 'a pointwise function group with a vector space target on the ranked ideal space'
---
## Definition

Use a nontrivial separable metrizable group admitting a compatible
real topological vector space structure as target in the
[pointwise function group](../../families/ranked-ideal-functions/index.md) on the
[ranked ideal space](../ranked-ideal-point/index.md) $X$.
For a real function $f$, continuity at the added point $p$ means
that $\{d:|f(d)-f(p)|\geq\varepsilon\}$ is small for each $\varepsilon>0$.

## Description

The [vector space structure](../../families/ranked-ideal-functions/values/real-tvs-topology.md)
allows a straight-line contraction. The space is
[Lindelöf](../../families/ranked-ideal-functions/values/lindelof.md) and regular, hence normal, yet
[not a D-space](../../families/ranked-ideal-functions/values/not-van-douwen-d-space.md).
In particular, for real-valued functions on a
[Tychonoff domain](../ranked-ideal-point/index.md), neither normality nor
Lindelöfness of the function space implies the D property.
