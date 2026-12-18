---
name: Normality for pseudonormal paracompact spaces with the T₀ property
kind: implication
hypotheses: [paracompact, pseudonormal, t0]
conclusion: normal
status: lean
lean: TopologyByExample.MinimalSeparation.para_t0
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md) space with
[the T₀ property](../properties/t0.md)
is [paracompact](../properties/paracompact.md).
Then it is [normal](../properties/normal.md).

## Proof

Every indistinguishability class is a singleton.
Extend an open cover of a point closure by its open complement, then take a locally finite open refinement. In particular
each point closure is compact, since the finitely many members containing
the point cover its closure.

For disjoint closed sets $A,B$, the [minimal closed set argument](minimal-closed-set-separation.md)
gives each point of $A$ an open neighbourhood whose closure misses $B$.
Refine the resulting cover of $A$ by a locally finite open family.
The union covers $A$, and its closure is the union of the individual
closures, so it misses $B$. $\blacksquare$
