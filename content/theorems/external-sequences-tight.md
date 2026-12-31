---
name: 'Refinements by external sequences of subspaces of countably tight spaces are countably tight'
kind: general
concerns:
  properties: [countable-tightness]
status: lean
lean: TopologyByExample.SequenceApex.Trace.tight
---
## Statement

If a space $Z$ has [countable tightness](../properties/countable-tightness.md),
then so does every
[refinement by external sequences](external-sequences-closure.md)
of a subset $X\subseteq Z$.

## Proof

For $x$ in the refined closure of $A\subseteq X$ but outside $A$, the
[description of closures](external-sequences-closure.md) shows that
one assigned sequence at $x$ has infinitely many terms in
$\overline A^Z$. For each of those terms choose a countable subset of
$A$ witnessing its ordinary closure membership. The union is countable
and the same sequence witnesses that its refined closure contains $x$.
For $x\in A$ use $\{x\}$. $\blacksquare$
