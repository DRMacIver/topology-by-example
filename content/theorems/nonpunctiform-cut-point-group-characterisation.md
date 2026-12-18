---
name: "A compact connected subset recognises the line in a group with a cut point"
kind: characterisation
hypotheses: [has-cut-point, admits-topological-group-structure, ~punctiform]
spaces: [real-line]
status: lean
lean: TopologyByExample.CutGroups.line_of_continuum
---
## Statement

Suppose $G$ is a [topological group](../properties/admits-topological-group-structure.md)
with a [cut point](../properties/has-cut-point.md).
If $G$ is [not punctiform](../properties/punctiform.md), then it is
homeomorphic to the [real line](../spaces/real-line/index.md).

## Proof

Take a [continuous bijection](cut-point-group-coarser-line.md)
$f:G\to\mathbb R$ and a nondegenerate compact connected set $K$ in $G$.
The restriction to $K$ is a homeomorphism onto a nondegenerate closed
interval. The inverse image of the interior of this interval is therefore
an open subset of $G$ homeomorphic to an open interval. Translates
cover $G$, proving local connectedness. The
[locally connected case](locally-connected-cut-point-group-characterisation.md)
now applies. $\blacksquare$
