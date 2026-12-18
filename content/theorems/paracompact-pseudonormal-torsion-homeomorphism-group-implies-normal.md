---
name: Normality for pseudonormal paracompact spaces with a torsion homeomorphism group
kind: implication
hypotheses: [paracompact, pseudonormal, torsion-homeomorphism-group]
conclusion: normal
status: lean
lean: TopologyByExample.MinimalSeparation.para_torsion
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md) space with
[a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [paracompact](../properties/paracompact.md).
Then it is [normal](../properties/normal.md).

## Proof

An infinite indistinguishability class would support a shift on a copy of the integers, giving a homeomorphism of infinite order.
Extend an open cover of a point closure by its open complement, then take a locally finite open refinement. In particular
each point closure is compact, since the finitely many members containing
the point cover its closure.

For disjoint closed sets $A,B$, the [minimal closed set argument](minimal-closed-set-separation.md)
gives each point of $A$ an open neighbourhood whose closure misses $B$.
Refine the resulting cover of $A$ by a locally finite open family.
The union covers $A$, and its closure is the union of the individual
closures, so it misses $B$. $\blacksquare$
