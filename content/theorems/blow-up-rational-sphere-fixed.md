---
name: Fixed points on the blow-up of a rational homology sphere
kind: general
concerns: {properties: [fixed-point-property, topological-manifold, compact, cw-complex]}
status: lean
lean: TopologyByExample.BlowUp.fixed_all
---
## Statement

Suppose $M$ is compact Hausdorff and locally homeomorphic to
$\mathbb R^{2n}$ with $n$ positive and even. Assume its positive
rational homology vanishes except in degree $2n$, where it has
dimension one. If the [blow-up](blow-up-side.md) in complex
dimension $n$ is a path-connected CW complex, then it has
the fixed-point property.

## Proof

The [homology splitting](blow-up-homology.md) gives the rational
homology of $\mathbb{CP}^n$. Thus each continuous self-map
has [Lefschetz number](blow-up-projective-trace.md)
$1+t+\cdots+t^n$ for some rational $t$. At $t=1$ this is
$n+1$. Otherwise it is $(t^{n+1}-1)/(t-1)$, positive because
the odd power $t\mapsto t^{n+1}$ is strictly increasing.
The blow-up is compact, so the Lefschetz fixed-point theorem
gives a fixed point. $\blacksquare$
