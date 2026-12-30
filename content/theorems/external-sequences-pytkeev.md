---
name: 'External sequences preserve the Pytkeev property'
kind: general
concerns:
  properties: [pytkeev]
status: lean
lean: TopologyByExample.SequenceApex.Trace.pytkeev_of
---
## Statement

If $Z$ is [Pytkeev](../properties/pytkeev.md), so is the
[refinement by external sequences](external-sequences-closure.md)
of any subset $X\subseteq Z$.

## Proof

Suppose $x\in X\setminus A$ lies in the refined closure of
$A\subseteq X$. Choose one assigned sequence at $x$ with infinitely
many terms in $\overline A^Z$. Each of those terms is outside $A$.
For each choose a countable family of infinite subsets of $A$
witnessing the Pytkeev property in $Z$. Combine these families.
Every refined neighbourhood of $x$ contains the trace of an open set
around one of the chosen terms and therefore contains a member of
the combined family. $\blacksquare$
