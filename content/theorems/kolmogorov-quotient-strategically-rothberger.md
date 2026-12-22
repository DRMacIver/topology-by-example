---
name: 'Strategically Rothberger spaces and the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: strategically-rothberger
status: lean
lean: TopologyByExample.QuotientCoverTests.wins_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [strategically Rothberger](../properties/strategically-rothberger.md) if and only if $X$ is.

## Proof

This is the case of the
[cover game correspondence](kolmogorov-quotient-cover-games.md) for
nonempty open covers, where
the second player selects one member of each cover and
wins if every point lies in a selected set.
The choices made at a turn may depend on the covers given up to that turn. $\blacksquare$
