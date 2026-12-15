---
name: A closed extension is strategically Rothberger iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: strategically-rothberger
status: lean
lean: TopologyByExample.SatX3.wins_closedExtension_iff
---
## Statement

$X^+$ is [strategically Rothberger](../properties/strategically-rothberger.md) if and only if $X$ is strategically Rothberger.

## Proof

The open covers of $X^+$ and of $X$ correspond to each other. An open cover of $X^+$ restricts to the
open cover of $X$ by its traces. An open cover of $X$ becomes an open cover of $X^+$ when the new point
$p$ is added to each member, and every nonempty open set of $X^+$ contains $p$. Moreover, a selection of
finitely many (or of one) members of a cover of $X$ corresponds to the selection of the members of a
cover of $X^+$ with those traces, which covers $X^+$ as soon as the traces cover $X$, since $p$ lies in
every nonempty member. Strategies are transported along these correspondences. For a strategy of $X$,
answer a play on $X^+$ by applying the strategy to the traces and returning, for each selected trace, a
member with that trace. For a strategy of $X^+$, answer a play on $X$ by applying the strategy to the
covers obtained by adding $p$, and returning the members whose enlargements were selected. Both
transports use only the information that the original strategy uses, so memory restrictions are kept.
If $X$ is empty, then $X^+$ is a point and both sides hold trivially. $\blacksquare$
