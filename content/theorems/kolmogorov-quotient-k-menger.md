---
name: The k-Menger property and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: k-menger
status: lean
lean: TopologyByExample.QuotientCoverTests.kMenger_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [$k$-Menger](../properties/k-menger.md) if and only if $X$ is.

## Proof

Apply the [cover game correspondence](kolmogorov-quotient-cover-games.md)
to covers by proper open sets that contain each compact subset in one
member. The $k$-Menger property allows finite choices made with knowledge
of the whole sequence of covers. $\blacksquare$
