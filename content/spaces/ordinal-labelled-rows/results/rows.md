---
name: 'Positive support from a full row'
status: lean
lean: TopologyByExample.Alpha.NoethTower.positive_row
---
## Statement

If $S\subseteq D$ contains row $\delta$, then $S$ is
[positive](shells.md) at a stage $p$ of ordinal coordinate $\delta$.

## Proof

At each node $(\delta,t)$ of the row, changing the $n$-th bit of
$\mathbf 1_t$ gives a sequence of distinct graph points of the row
converging to $g(\delta,t)$. Thus the graph of the whole row
consists of accumulation points of $g[S]$.
Its own accumulation points have ordinal coordinate $\delta$,
and it has at least one by compactness of $\{\delta\}\times K$.
Apply the [shell argument](shells.md).
$\blacksquare$
