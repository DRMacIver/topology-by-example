---
name: 'Bucket-handle refinement with ultrafilter limits'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BucketHandle.Tower.TowerRefinement
  module: TopologyByExample.Spaces.BucketHandleTower
forms:
  subject: the bucket-handle refinement with ultrafilter limits
---
## Definition

Let $B$ be the [bucket-handle continuum](../bucket-handle/index.md). The construction uses the following choices.

*The points.* The uncountable compact metrizable space $B$ contains a homeomorphic copy $C$ of the Cantor set. Let $\Sigma$ be the set of all sequences $s=(s_m)$ in $C$ for which the closure $\overline s$ of $\{s_m:m\in\mathbb N\}$ is uncountable. There are at most $\mathfrak c$ such sequences. Every closure $\overline s$ is an uncountable closed subset of $C$, so it has $\mathfrak c$ points. By transfinite recursion we can choose points $t_{s,k}\in\overline s$ for all $s\in\Sigma$ and $k\in\mathbb N$, and a set $G\subseteq C$ of cardinality $\mathfrak c$, such that all points $t_{s,k}$ are different and none of them is in $G$.

*The ultrafilters.* Let $I$ be the set of all pairs $(s,k)$ with $s\in\Sigma$, $k\in\mathbb N$ and $s_m\in G$ for all $m$. For $i=(s,k)\in I$ we write $t_i=t_{s,k}$, and we fix an ultrafilter $\mathcal U_i$ on $B$ that contains the set $\{s_m:m\in\mathbb N\}$ and all neighbourhoods of $t_i$. It exists because $t_i\in\overline s$. We have $G\in\mathcal U_i$.

*The ideals.* Let $D$ be a countable dense subset of $B$. The subsets of $B\setminus D$ form a codense ideal. It is [contained in a maximal codense ideal](../../theorems/maximal-codense-ideals.md) $\mathcal M$. For $i\in I$ let $\mathcal J_{t_i}=\{E\in\mathcal M:E\notin\mathcal U_i\}$. This is an ideal, since an ultrafilter that contains the union of two sets contains one of them. For all other $x\in B$ let $\mathcal J_x=\mathcal M$.

The set $C$ is closed. It is nowhere dense, as we show below, and so it is a member of $\mathcal M$. The space $Y$ is the [refinement](../../glossary/maximal-codense-ideal.md) of $B$ by the ideals $\mathcal J_x$, with the exceptional set $C$. So a set $W\subseteq B$ is open in $Y$ if for every $x\in W$ there are an open subset $U$ of $B$ with $x\in U$ and a set $E\in\mathcal J_x$ such that $U\setminus E\subseteq W$.

*The set $C$ is nowhere dense in $B$.* Otherwise there is a nonempty open subset $U$ of $B$ with $U\subseteq C$. Let $x\in U$. There is a set $V$ that is open and closed in $C$ with $x\in V\subseteq U$. Then $V$ is open in $U$, and so in $B$, and it is compact. As $B$ is connected, $V=B$. But $B$ has more than one point, and the connected subsets of $C$ have at most one point, a contradiction.

## Description

We use the following facts.

1. *No ultrafilter $\mathcal U_i$ contains a finite set.* Otherwise $\{x\}\in\mathcal U_i$ for some $x$. Every neighbourhood of $t_i$ contains $x$, so $x=t_i$. But $G\in\mathcal U_i$ and $t_i\notin G$.
2. *If $E\in\mathcal M$ and $E\cap G=\emptyset$, then $E$ and all its subsets are closed and discrete in $Y$.* We have $E\notin\mathcal U_i$ for all $i\in I$, since $G\in\mathcal U_i$. So $E\in\mathcal J_x$ for all $x$, and the [basic properties](../../glossary/maximal-codense-ideal.md) of refinements apply. In particular, every set $L$ of points $t_i$ is closed and discrete in $Y$, because $L\subseteq C\in\mathcal M$ and $L\cap G=\emptyset$.
3. *The set $B\setminus D$ and all finite sets are members of $\mathcal M$.* The connected T₁ space $B$ has no isolated points, so finite sets are nowhere dense.

The space is [biconnected](biconnected.md) and has [no dispersion point](has-dispersion-point.md), but it has a [countable dispersion set](has-countable-dispersion-set.md). It is [pseudocompact](pseudocompact.md), [functionally Hausdorff](functionally-hausdorff.md), [separable](separable.md), [anticompact](anticompact.md) and [countably tight](countable-tightness.md). It is [not countably metacompact](countably-metacompact.md), although the [separable refinement](../../families/separable-maximal-refinements/index.md) of the same continuum, which uses the ideal $\mathcal M$ at every point, is [countably metacompact](../../families/separable-maximal-refinements/values/countably-metacompact.md).
