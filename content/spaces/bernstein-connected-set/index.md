---
name: Bernstein's connected set
cross_ids:
  steen-seebach: [124]
  pi-base: S000121
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.BernsteinPlane.carrier
  module: TopologyByExample.Spaces.BernsteinConnectedSet
forms:
  subject: Bernstein's connected set
---
## Definition

A subset of $\mathbb{R}^2$ is *nondegenerate* if it has at least two points. Let $C \subseteq [0, 1]$ be the middle-thirds Cantor set, and define
$$
M = \bigcup_{p, q \in \mathbb{Q},\ p < q} \bigl(p + (q - p)C\bigr),
\qquad D = (M \times \mathbb{R}) \cup (\mathbb{R} \times M).
$$
The set $D$ is [meagre in $\mathbb{R}^2$ and meets every nondegenerate closed connected subset of $\mathbb{R}^2$ in $\mathfrak{c}$ points](../../theorems/meagre-plane-continuum-intersections.md).

Because $\mathbb{R}^2$ has a countable base, it has at most $2^{\aleph_0} = \mathfrak{c}$ closed subsets, while the vertical lines $\{r\} \times \mathbb{R}$ ($r \in \mathbb{R}$) provide $\mathfrak{c}$ distinct nondegenerate closed connected subsets. Thus the family of all nondegenerate closed connected subsets of $\mathbb{R}^2$ has cardinality $\mathfrak{c}$; enumerate it without repetition as $(C_\alpha)_{\alpha < \mathfrak{c}}$, indexed by the initial ordinal of cardinality $\mathfrak{c}$. By transfinite recursion, choose at each stage $\alpha < \mathfrak{c}$ two distinct points
$$
a_\alpha, b_\alpha \in (C_\alpha \cap D) \setminus \{a_\beta, b_\beta : \beta < \alpha\}.
$$
At each stage $\alpha < \mathfrak{c}$, the set $C_\alpha \cap D$ has cardinality $\mathfrak{c}$ whereas $\{a_\beta, b_\beta : \beta < \alpha\}$ has cardinality strictly less than $\mathfrak{c}$, so two distinct choices always exist.

**Bernstein's connected set** is $A = \{a_\alpha : \alpha < \mathfrak{c}\}$, equipped with the subspace topology inherited from the Euclidean plane $\mathbb{R}^2$.

## Description

The space $A$ has [cardinality $\mathfrak{c}$](cardinality-c.md), is [metrizable](metrizable.md), [second countable](second-countable.md), [connected](connected.md) and [locally connected](locally-connected.md), yet it is [totally path-disconnected](totally-path-disconnected.md). It is [not σ-compact](sigma-compact.md), is [not of second category](second-category.md) (it is meagre in itself), [admits no compatible complete metric](results/not-completely-metrizable.md), and [no point has a compact neighbourhood](results/no-compact-neighbourhoods.md).
