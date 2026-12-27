---
name: 'The pseudo-unstable points form a $G_\delta$'
kind: general
concerns:
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.UnstablePoint.isGδ_pseudoAvoids
---
## Statement

The [pseudo-unstable points](pseudo-unstable-point-criterion.md) of
a compact metric space $X$ form a $G_\delta$ subset of $X$.

## Proof

For each $n\ge 1$, consider all compact connected families $K$ of
self-maps containing the identity and lying in its uniform $1/n$-ball.
Let $U_n$ be the union of $X\setminus f(X)$ over all $f$ in all such
families. Each $U_n$ is open since $f(X)$ is compact.

The [small family criterion](pseudo-unstable-point-criterion.md)
identifies the pseudo-unstable points with $\bigcap_n U_n$.
$\blacksquare$
