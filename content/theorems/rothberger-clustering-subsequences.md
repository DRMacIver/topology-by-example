---
name: Convergent subsequences in Rothberger spaces
kind: general
concerns:
  properties: [rothberger, sequentially-compact]
status: lean
lean: TopologyByExample.CoverGames.rothberger_subsequence
---
## Statement

Let $(x_n)$ be a sequence in a [Rothberger space](../properties/rothberger.md).
If every subsequence has a cluster point, then some subsequence converges.

## Proof

Suppose no subsequence converges. Use the
[adaptive formulation of the Rothberger property](target-family-adaptive.md)
with singletons as targets. Start with the given sequence. At each step
offer all open sets missing infinitely many terms of the current sequence.
They cover the space since the current sequence converges to no point.
For each possible choice fix a subsequence missing the chosen set
entirely and take that subsequence as the next state.

There is a play in which the chosen open sets $U_n$ cover the space.
Take the $n$th term of the sequence at the start of inning $n$.
These terms form a subsequence of the original sequence since at
each step we pass to a subsequence and increase the position by one.
For each $n$ all subsequent terms miss $U_n$. Thus this diagonal
subsequence has no cluster point, a contradiction. $\blacksquare$
