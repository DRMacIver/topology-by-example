---
name: Indecomposable continua have no pseudo-unstable points
kind: general
concerns:
  properties: [continuum-space]
status: lean
lean: TopologyByExample.UnstablePoint.not_pseudoAvoids_of_indecomposable
---
## Statement

No point of a nondegenerate
[indecomposable continuum](indecomposable-subcontinua-nowhere-dense.md)
is [pseudo-unstable](pseudo-unstable-point-criterion.md).

## Proof

If $p$ were pseudo-unstable, choose disjoint open neighbourhoods
$U,V$ of $p$ and of another point. There is an
[open neighbourhood](pseudo-unstable-point-neighbourhoods.md)
$W\subseteq U$ of $p$ whose complement is connected. Then
$X\setminus W$ is a proper subcontinuum containing the nonempty
open set $V$. This contradicts
[nowhere density of proper subcontinua](indecomposable-subcontinua-nowhere-dense.md).
$\blacksquare$
