---
name: '$\omega$-Menger spaces and the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: omega-menger
status: lean
lean: TopologyByExample.QuotientCoverTests.wins_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [$\omega$-Menger](../properties/omega-menger.md) if and only if $X$ is.

## Proof

This is the case of the
[cover game correspondence](kolmogorov-quotient-cover-games.md) for
covers by proper open sets in which every finite subset lies in one member, where
the second player selects finitely many members of each cover and
wins if every finite subset lies in one selected set.
The choices may depend on the whole sequence of covers. $\blacksquare$
