---
name: 'Two countable sets that no countable closed cover separates'
kind: general
status: lean
lean: TopologyByExample.SetTheory.CohenRowTraces.Traces.obstruction
concerns:
  properties: [second-countable]
---
## Statement

Assume the first clause of the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).
Every [second countable](../properties/second-countable.md) space
$X$ of size greater than $\aleph_1$ has two disjoint countable
subsets $A,B$ such that every countable closed cover of $X$ has
a member meeting both $A$ and $B$.

## Proof

Choose distinct $x_\xi\in X$ for $\xi<\omega_2$. Take the cofinal
sets $D_n$ from the [closed cover formulation](cohen-closed-covers.md).
For each $n$, choose two distinct indices in $D_n$ avoiding all
earlier choices. Put the point at the first index in $A$ and
the point at the second in $B$. The two resulting sets are disjoint.
Each countable closed cover has a member containing all terms indexed
by some $D_n$, hence containing that pair. $\blacksquare$
