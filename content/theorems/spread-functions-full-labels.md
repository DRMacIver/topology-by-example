---
name: 'Compact extremally disconnected spaces of size $2^{\mathfrak c}$ have labellings for which infinite sets accumulate at every label'
kind: general
concerns: {properties: [extremally-disconnected, compact, t2]}
status: lean
lean: TopologyByExample.SpreadClosure.spread_labels
---
## Statement

Let $K$ be an infinite [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space of cardinality $2^{\mathfrak c}$. For every nonempty $P$ of
cardinality at most $2^{\mathfrak c}$ there is a function
$\ell:K\to P$ such that every infinite subset of $K$ has, for each
$p\in P$, an accumulation point $x$ with $\ell(x)=p$.

## Proof

Write $\kappa=2^{\mathfrak c}$. The [accumulation point argument](spread-functions-dense-subspaces.md)
uses only compactness, Hausdorffness and extremal disconnectedness.
It gives $\kappa$ accumulation points of any infinite subset of $K$.
List all pairs $(s,p)$ of an injective sequence in $K$ and an element
of $P$. There are at most $\kappa^{\aleph_0}\cdot\kappa=\kappa$
pairs. Well order them in order type at most the initial ordinal of
$\kappa$. At each step choose a fresh accumulation point of the range
of $s$ and assign it label $p$. Fewer than $\kappa$ points have been
used at that stage, even if $\kappa$ is singular. Assign any label to
all remaining points. Every infinite set contains the range of some
injective sequence. $\blacksquare$
