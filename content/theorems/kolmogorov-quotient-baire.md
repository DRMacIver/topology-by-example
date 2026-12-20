---
name: The Baire property is invariant under the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: baire
status: lean
lean: TopologyByExample.KolmogorovQuotient.baireSpace_iff
---
## Statement

A space $X$ is [Baire](../properties/baire.md) if and only if its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) is Baire.

## Proof

Let $q:X\to Q$ be the quotient map. Every open set of $X$ is a union
of fibres of $q$, so taking inverse images gives a bijection from the
open sets of $Q$ to those of $X$. This bijection preserves nonemptiness
in both directions and takes intersections to intersections.

A subset of $Q$ meets every nonempty open set exactly when its inverse
image does so in $X$. Thus sequences of dense open sets correspond, and
the intersection of such a sequence is dense in $Q$ exactly when the
intersection of its inverse images is dense in $X$. $\blacksquare$
