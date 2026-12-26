---
name: Strict Fréchet–Urysohn selection and Kolmogorov quotients
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.StrictlyFrechetUrysohn.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md) if and only if $X$ is strictly Fréchet–Urysohn.

## Proof

Every open set is a union of indistinguishability classes. Hence the
quotient map is an [open continuous surjection](strictly-frechet-urysohn-open-images.md),
so the property passes to the quotient. The same observation shows that
the map induces the topology of $X$, giving the [converse](strict-frechet-induced.md). $\blacksquare$
