---
name: Vanishing Euler characteristic in finite-dimensional countably metacompact meta-Lindelöf H-spaces
kind: implication
hypotheses: [semilocally-contractible, path-connected, h-space, ~rationally-acyclic, finite-dimensional, meta-lindelof, countably-metacompact]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.countably_metacompact
lean_proof: "TopologyByExample.HSpaceEuler.countably_metacompact h1 h4"
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) of
[finite dimension](../properties/finite-dimensional.md).
Suppose $X$ is [meta-Lindelöf](../properties/meta-lindelof.md)
and [countably metacompact](../properties/countably-metacompact.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

A finite family of singular simplices gives a continuous map
from the disjoint union of their domains, a compact second countable
space. For a bound $d$ on the dimension, the
[compact image refinement](finite-dimension-compact-images.md)
covers the union of their images with multiplicity at most $(d+1)(d+2)$.
The [criterion for H-spaces](h-space-euler-bounded-refinements.md)
therefore applies. $\blacksquare$
