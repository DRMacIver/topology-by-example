---
name: 'Local Euclidean models under duplication in compact open patches'
kind: general
concerns:
  properties: [locally-euclidean, locally-euclidean-half-space, locally-n-euclidean, locally-n-euclidean-half-space]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.model
---
## Statement

For [duplication in compact open patches](compact-open-patch-duplication.md),
a point $z\in X$ admits a chart of dimension $n$ exactly when
$\pi(z)\in M$ does. This holds for both
[Euclidean](../properties/locally-euclidean.md) and
[Euclidean half-space](../properties/locally-euclidean-half-space.md)
models.

## Proof

Take a chart $s_K$ containing $z$. It is a homeomorphism from $M$
onto an open subset of $X$, taking $\pi(z)$ to $z$. Transfer
any chart of $M$ via this homeomorphism. Conversely, restrict
any chart at $z$ to the intersection of its domain with $s_K[M]$
and pull back via $s_K$. The restricted chart still has open
image in the same model. $\blacksquare$
