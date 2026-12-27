---
name: "Projecting a σ-locally finite $\\pi$-base along a somewhere dense subspace"
kind: general
concerns: {properties: [sigma-locally-finite-pi-base, quasi-h-closed]}
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_prod_of_somewhereDense_quasiHClosed
---
## Statement

Suppose $X\times Y$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).
If $Y$ has a [quasi-H-closed](../properties/quasi-h-closed.md)
subspace $K$ for which $\operatorname{int}\overline K$ is nonempty,
then $X$ has a σ-locally finite $\pi$-base.

## Proof

Take the traces of each locally finite family on $X\times K$
and project them onto $X$, discarding empty projections.
The traces are locally finite families of open sets, so
[their projections are locally finite](quasi-h-closed-locally-finite-projections.md)
and open.

Given nonempty open $U\subseteq X$, choose a member of the
original $\pi$-base inside $U\times\operatorname{int}\overline K$.
It meets $X\times K$ because its projection onto $Y$ is
nonempty, open and contained in $\overline K$. Projecting its
trace thus gives a nonempty open subset of $U$. $\blacksquare$
