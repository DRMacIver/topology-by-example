---
name: 'Refinements by external sequences of subspaces of Pytkeev spaces have the Pytkeev property'
kind: general
concerns:
  properties: [pytkeev]
status: lean
lean: TopologyByExample.SequenceApex.Trace.pytkeev_of
---
## Statement

If a space $Z$ has the [Pytkeev property](../properties/pytkeev.md), then so
does every [refinement by external sequences](external-sequences-closure.md)
of a subset $X\subseteq Z$.

## Proof

Suppose $x\in X\setminus A$ lies in the refined closure of
$A\subseteq X$. By the [description of closures](external-sequences-closure.md) one assigned
sequence at $x$ has infinitely many terms in $\overline A^Z$. Each of those terms is outside $A$.
For each choose a countable family of infinite subsets of $A$
witnessing the Pytkeev property in $Z$. Combine these families.
Every refined neighbourhood of $x$ contains the trace of an open set
around one of these terms and therefore contains a member of
the combined family. $\blacksquare$
