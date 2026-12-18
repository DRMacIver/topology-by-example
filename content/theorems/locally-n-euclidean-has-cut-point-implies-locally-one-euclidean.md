---
name: 'A cut point forces dimension one'
kind: implication
hypotheses: [locally-n-euclidean, has-cut-point]
conclusion: locally-one-euclidean
status: lean
lean: TopologyByExample.LocalModels.cutOne
cross_ids:
  pi-base: [T000761]
---
## Statement

If a locally $n$-Euclidean space has a cut point, it is locally one-dimensional Euclidean.

## Proof

Let $p$ be a cut point and $W$ a chart neighbourhood corresponding
to an open ball centred at the image of $p$. The space is $T_1$ since
each point has a Hausdorff neighbourhood. Hence a separation of
$X\setminus\{p\}$ consists of two open sets in $X$. Both must meet
$W$, since otherwise adjoining $W$ to the other would separate $X$.

Thus $W\setminus\{p\}$ is disconnected. In dimension zero it is empty,
and in dimensions at least two a punctured ball is path connected.
This leaves dimension one.
$\blacksquare$
