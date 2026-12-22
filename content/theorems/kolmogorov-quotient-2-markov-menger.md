---
name: '2-Markov Menger spaces and the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: 2-markov-menger
status: lean
lean: TopologyByExample.QuotientCoverTests.wins_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [2-Markov Menger](../properties/2-markov-menger.md) if and only if $X$ is.

## Proof

This is the case of the
[cover game correspondence](kolmogorov-quotient-cover-games.md) for
nonempty open covers, where
the second player selects finitely many members of each cover and
wins if every point lies in a selected set.
The choices made at a turn may depend only on the turn number and the last two covers. $\blacksquare$
