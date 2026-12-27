---
name: Strong Fréchet–Urysohn selection and Kolmogorov quotients
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: strongly-frechet-urysohn
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md) if and only if $X$ is strongly Fréchet–Urysohn.

## Proof

Every open set is a union of indistinguishability classes. Hence the
quotient map is an [open continuous surjection](strongly-frechet-urysohn-open-images.md),
so the property passes to the quotient. The same observation shows that
the map induces the topology of $X$, giving the [converse](strong-frechet-induced.md). $\blacksquare$
