---
name: Weak quasi-minimality at a regular cardinal
kind: general
concerns:
  properties: [t0, indiscrete, finite, toronto]
status: lean
lean: TopologyByExample.WeaklyQuasiMinimal.indiscrete_of_regular
---
## Statement

Let $X$ be an infinite space of regular cardinality $\kappa$ which
fails [T₀](../properties/t0.md). If $X$ embeds in every subspace
of size $\kappa$, then $X$ is [indiscrete](../properties/indiscrete.md).

## Proof

Otherwise the [number of classes of indistinguishable points](weak-quasi-minimal-classes.md)
would equal $\operatorname{cf}(\kappa)$ and be less than $\kappa$.
This contradicts regularity, which says $\operatorname{cf}(\kappa)=\kappa$. $\blacksquare$
