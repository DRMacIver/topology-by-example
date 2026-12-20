---
name: Compact spaces with $G_\delta$ points have cardinality at most $\mathfrak c$
kind: implication
hypotheses: [compact, gdelta-points]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactGDelta.cardinal_le
---
## Statement

Every [compact](../properties/compact.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Let $X$ be such a space. We may assume $X$ is nonempty. For each
$x\in X$ fix open sets $U(x,n)$ with
$\bigcap_{n\in\mathbb N}U(x,n)=\{x\}$.

Build an increasing family of sets $H_\alpha$ for $\alpha<\omega_1$,
starting with one point and taking unions at limits. At each
successor step perform both of the following operations for every
sequence in $H_\alpha$.

* Add a cluster point of the sequence in $X$, using compactness.
* For every finite family of sets $U(x,n)$ with centres $x$ among
  the terms of the sequence, if its union misses some point of $X$,
  add one such point.

Each sequence contributes only countably many points. Since
$\mathfrak c^{\aleph_0}=\mathfrak c$, each stage has cardinality at
most $\mathfrak c$, as does $H=\bigcup_{\alpha<\omega_1}H_\alpha$.

Every sequence in $H$ lies in a single stage, so it has a cluster
point in $H$. Thus $H$ is countably compact and hence
[compact](compact-gdelta-countably-compact-subsets.md).

Suppose $p\in X\setminus H$. For each $x\in H$ choose $U(x,n)$
missing $p$. Finitely many of these sets cover $H$. Their centres
occur together in some sequence in $H$, so the second operation
puts a point of $H$ outside their union. This contradiction gives
$H=X$. $\blacksquare$
