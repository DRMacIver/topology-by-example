---
name: Ultrafilter extension of a Cantor cube
construction: base
lean:
  type: TopologyByExample.UltrafilterCubeExtension.Space
  module: TopologyByExample.Spaces.UltrafilterCubeExtension
forms:
  subject: the ultrafilter extension of a Cantor cube
---
## Definition

Let $P=\omega_1\times\mathbb N$ and choose an
[ultrafilter](../uniform-ultrafilter-omega1/index.md) $\mathcal F$ on $P$
containing every cocountable set and every tail
$\omega_1\times[n,\infty)$. Call a subset of $P$ *large* if it belongs
to $\mathcal F$, and *small* otherwise.

Use the pairs $(S,q)$ with $S$ small and $q\in P$ as the coordinate set
$I$ of a Cantor cube $Y=\{0,1\}^I$. For each $p\in P$ let $K_p$ be the
closed face of $Y$ specified by
$$
x(S,q)=\mathbf 1_{\{p\}}(q)\qquad\text{whenever }p\in S.
$$
All other coordinates are free on $K_p$.

Form $X$ by adjoining to $Y$ a point $a_p$ for each $p\in P$. Keep $Y$
as an open subspace. A neighbourhood base at $a_p$ consists of the sets
$$
\{a_p\}\cup(V\setminus K_p)
$$
where $V$ is open in $Y$ and contains $K_p$.

## Description

The space is [locally compact](locally-compact.md). Each nondegenerate
connected subset contains $a_p$ for a large set of labels $p$, so any
two such subsets intersect. The whole space is
[biconnected](biconnected.md), and even after a countable deletion a
nondegenerate connected subset remains. Thus $X$ has
[no countable dispersion set](has-countable-dispersion-set.md).
