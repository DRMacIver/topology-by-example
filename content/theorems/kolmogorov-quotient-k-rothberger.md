---
name: '$k$-Rothberger spaces and the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: k-rothberger
status: lean
lean: TopologyByExample.QuotientCoverTests.wins_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [$k$-Rothberger](../properties/k-rothberger.md) if and only if $X$ is.

## Proof

This is the case of the
[cover game correspondence](kolmogorov-quotient-cover-games.md) for
covers by proper open sets in which every compact subset lies in one member, where
the second player selects one member of each cover and
wins if every compact subset lies in one selected set.
The choices may depend on the whole sequence of covers. $\blacksquare$
