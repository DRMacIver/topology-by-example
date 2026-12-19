---
name: Quasi-sobriety and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: quasi-sober
status: lean
lean: TopologyByExample.KolmogorovQuotient.quasiSober_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
is [quasi-sober](../properties/quasi-sober.md) if and only if the space is.

## Proof

Let $q:X\to Y$ identify topologically indistinguishable points.
Every closed subset of $X$ is a union of fibres. Hence direct and
inverse image give mutually inverse bijections between the closed
subsets of $X$ and $Y$. Both preserve finite unions and inclusions,
so they restrict to bijections between nonempty irreducible closed sets.

The image of $\overline{\{x\}}$ is $\overline{\{q(x)\}}$, since each
is the smallest closed set containing the corresponding point.
Thus a generic point of a closed set maps to a generic point of its
image, and every representative of a generic point in $Y$ is generic
for the inverse image. $\blacksquare$
