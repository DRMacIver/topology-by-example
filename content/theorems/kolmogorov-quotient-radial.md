---
name: Radiality and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: radial
status: lean
lean: TopologyByExample.KolmogorovQuotient.radialSpace_iff
---
## Statement

A space is [radial](../properties/radial.md) if and only if its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

Suppose $f:X\to Y$ induces the topology on $X$ and $Y$ is radial.
For $x\in\overline A$ in $X$, take a well-ordered subset of $f(A)$
converging to $f(x)$. Choose a representative in $A$ of each of its
points and give these representatives the same order. They converge
to $x$ because every open neighbourhood of $x$ is the inverse image
of one of $f(x)$. Thus $X$ is radial.

The quotient map induces the topology on its domain, since it is
open and every open set is a union of fibres. Any section embeds the
quotient in the original space. Applying the argument to the quotient
map and to a section gives both implications. $\blacksquare$
