---
name: 'Uncountably many homeomorphisms in a half-line chart'
kind: implication
hypotheses: [locally-half-line, quasi-regular]
conclusion: ~countable-homeomorphism-group
conditions: [nonempty]
status: lean
lean: TopologyByExample.HalfLineBridges.Bends.uncountable
---
## Statement

A nonempty [quasi-regular](../properties/quasi-regular.md) space $X$
[locally a Euclidean half-line](../properties/locally-half-line.md)
has [uncountably many homeomorphisms](../properties/countable-homeomorphism-group.md).

## Proof

As in the [Cantor set argument](half-line-charts-contain-cantor-set.md),
$X$ contains an open copy $U$ of the line. Choose a nonempty open set
$V$ with $\overline V\subseteq U$ by quasi-regularity. Take a nondegenerate
compact interval $[a,b]$ in $V$. This interval is closed in $U$, and its
closure in $X$ is contained in $\overline V\subseteq U$, so it is closed
in $X$.

For any $c,d\in(a,b)$ the increasing piecewise linear homeomorphism of
$[a,b]$ taking $c$ to $d$ and linear on either side of $c$ extends by
the identity outside the interval. Indeed, $[a,b]$ and $X\setminus(a,b)$
are closed and the maps agree at both endpoints. The same argument
works for the inverse. With $c$ fixed, the uncountably many choices of
$d$ give distinct homeomorphisms. $\blacksquare$
