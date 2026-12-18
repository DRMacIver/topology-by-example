---
name: A disjoint sum is Markov Rothberger iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: markov-rothberger
status: lean
lean: TopologyByExample.CoverGames.markov_rothberger_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[Markov Rothberger](../properties/markov-rothberger.md) if and only if
both $X$ and $Y$ are Markov Rothberger.

## Proof

By the [point-target theorem](markov-rothberger-point-targets.md), a
Markov Rothberger space admits a countable set of targets such that each
point belongs to every neighbourhood of some target. The empty set of
targets works for the empty space. Conversely, schedule each target for a
turn and at that turn select a cover member containing it. This strategy
covers the space.

In a sum every neighbourhood of a target restricts to a neighbourhood in
its summand, and every open neighbourhood in that summand is open in the
sum. Hence the targets in each summand cover exactly the same points there
as in the sum, and no points of the other summand. We can take the union
of the two sets of targets in one direction and restrict to the summands
in the other. $\blacksquare$
