---
name: 'Prüfer centres and Ψ-like spaces'
kind: general
status: lean
lean: TopologyByExample.Pruefer.spectrum_iff_realizes
---
## Statement

Let $\kappa$ be uncountable. There is a
[pseudonormal Prüfer surface](../families/prufer-surfaces/index.md)
with $\kappa$ centres if and only if there is a pseudonormal
[Ψ-like space](psi-cardinal-spectrum.md) of cardinality $\kappa$.

## Proof

*Given the Ψ-like space.* The
[cardinality theorem for Ψ-like spaces](psi-cardinal-spectrum.md)
gives a $\lambda$-set of size $\kappa$ in Cantor space. By the
[centre set criterion](prufer-cardinal-spectrum.md) this gives the
required surface.

*Given the surface.* The [centre set criterion](prufer-cardinal-spectrum.md)
gives a $\lambda$-set of cardinality $\kappa$. By the
[cardinality theorem for Ψ-like spaces](psi-cardinal-spectrum.md)
this gives the required space. $\blacksquare$
