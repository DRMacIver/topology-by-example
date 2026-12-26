---
name: Dense locally compact subspaces of Hausdorff spaces are open
kind: general
status: lean
lean: TopologyByExample.Nyikos.Local.isOpenEmbedding_of_dense
concerns:
  properties: [locally-compact, t2]
---
## Statement

If $e:Y\to Z$ is an embedding with dense image,
$Y$ is [locally compact](../properties/locally-compact.md) and $Z$
is Hausdorff, then $e$ is an open embedding.

## Proof

Identify $Y$ with its image. Given $y\in Y$, take a compact
neighbourhood $K$ of $y$ in $Y$ and an open set $U$ in $Z$ with
$y\in U$ and $U\cap Y\subseteq K$. Density gives
$U\subseteq\overline{U\cap Y}$. Since $K$ is compact in the
Hausdorff space $Z$, it is closed there. Thus $U\subseteq K\subseteq Y$.
This proves that $Y$ is open in $Z$. $\blacksquare$
