---
name: 'External sequences preserve countable tightness'
kind: general
concerns:
  properties: [countable-tightness]
status: lean
lean: TopologyByExample.SequenceApex.Trace.tight
---
## Statement

If $Z$ has [countable tightness](../properties/countable-tightness.md),
so does the [refinement by external sequences](external-sequences-closure.md)
of any subset $X\subseteq Z$, for arbitrarily many assigned sequences.

## Proof

For $x$ in the refined closure of $A\subseteq X$ but outside $A$,
one assigned sequence at $x$ has infinitely many terms in
$\overline A^Z$. For each of those terms choose a countable subset of
$A$ witnessing its ordinary closure membership. The union is countable
and the same sequence witnesses that its refined closure contains $x$.
For $x\in A$ use $\{x\}$. $\blacksquare$
