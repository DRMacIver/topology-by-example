---
name: Separable submaximal spaces are σ-discrete
kind: implication
hypotheses: [separable, submaximal]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.SubmaximalSpace.sigmaDiscrete
---
## Statement

Every [separable](../properties/separable.md)
[submaximal](../properties/submaximal.md) space is
[σ-discrete](../properties/sigma-discrete.md).

## Proof

Take a countable dense set $D$. Every subset of $X\setminus D$
is closed since its complement contains $D$, hence is dense and
therefore open. In particular $X\setminus D$ is closed and discrete.
This set and the singletons of points of $D$ give the required cover.
$\blacksquare$
