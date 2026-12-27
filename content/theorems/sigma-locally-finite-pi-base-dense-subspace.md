---
name: 'Dense inducing maps pull back σ-locally finite $\pi$-bases'
kind: general
concerns:
  properties: [sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_dense_inducing
---
## Statement

Let $f\colon X\to Y$ have dense range, with the open sets of $X$
precisely the preimages of open sets of $Y$. If $Y$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md),
then so does $X$. In particular, dense subspaces inherit this property.

## Proof

Take preimages of the members of the $\pi$-base. Density of the
range keeps each preimage nonempty. A nonempty open set in $X$
is the preimage of a nonempty open set of $Y$, so contains one
of these preimages. A neighbourhood witnessing local finiteness at
$f(x)$ pulls back to one witnessing local finiteness at $x$. $\blacksquare$
