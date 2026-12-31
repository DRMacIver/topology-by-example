---
name: 'A point of a space with points duplicated in compact open patches has the same local Euclidean models as its projection'
kind: general
concerns:
  properties: [locally-euclidean, locally-euclidean-half-space, locally-n-euclidean, locally-n-euclidean-half-space]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.model
---
## Statement

Let $X$, $\pi:X\to M$, $i:P\to M$ and the copies $o[M]$, $e[P]$ be as in
[duplication in compact open patches](compact-open-patch-duplication.md). Let $z\in X$ and $n\ge 0$.

* The point $z$ has an open neighbourhood homeomorphic to an open subset of
  $\mathbb R^n$ if and only if $\pi(z)$ has one in $M$.
* The same holds with $\mathbb R^n$ replaced by the
  [half-space $H^n$](../properties/locally-n-euclidean-half-space.md).

## Proof

Take a chart $s_K$ containing $z$. It is a homeomorphism from $M$
onto an open subset of $X$, taking $\pi(z)$ to $z$. Transfer
any chart of $M$ via this homeomorphism. Conversely, restrict
any chart at $z$ to the intersection of its domain with $s_K[M]$
and pull back via $s_K$. The restricted chart still has open
image in the same model. $\blacksquare$

So $X$ is [locally Euclidean](../properties/locally-euclidean.md), or
[locally a Euclidean half-space](../properties/locally-euclidean-half-space.md),
exactly when $M$ is, and with the same dimensions.
