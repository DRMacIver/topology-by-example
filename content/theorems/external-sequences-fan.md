---
name: 'Refinements by external sequences inside a first countable Hausdorff space are discrete if they have countable fan tightness'
kind: general
concerns:
  properties: [countable-fan-tightness, discrete, first-countable, t2]
status: lean
lean: TopologyByExample.SequenceApex.Trace.discrete
---
## Statement

Let $X$ be a subset of a [first countable](../properties/first-countable.md)
[Hausdorff](../properties/t2.md) space $Z$. If a
[refinement of $X$ by external sequences](external-sequences-closure.md)
has [countable fan tightness](../properties/countable-fan-tightness.md),
then it is [discrete](../properties/discrete.md).

## Proof

At a nonisolated point $x$ of the refinement choose a decreasing
ordinary neighbourhood base $U_n$ in $Z$. The refined closure of
each $(U_n\cap X)\setminus\{x\}$ contains $x$. Take finite sets
$B_n$ from these respective sets. The union of all $B_n$ together
with $x$ is compact in $Z$, since any neighbourhood of $x$ covers
all but finitely many of its points. Its open complement contains
every external sequence at $x$, hence gives a refined neighbourhood
missing $\bigcup_n B_n$. This contradicts countable fan tightness. $\blacksquare$
