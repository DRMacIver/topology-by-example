---
name: Normality for pseudonormal paracompact spaces with no injective convergent sequence
kind: implication
hypotheses: [paracompact, pseudonormal, ~has-nontrivial-convergent-sequence]
conclusion: normal
status: lean
lean: TopologyByExample.MinimalSeparation.para_sequence
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md) space with
[no injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [paracompact](../properties/paracompact.md).
Then it is [normal](../properties/normal.md).

## Proof

Any injective sequence inside an infinite indistinguishability class would converge to every point of the class.
Extend an open cover of a point closure by its open complement, then take a locally finite open refinement. In particular
each point closure is compact, since the finitely many members containing
the point cover its closure.

For disjoint closed sets $A,B$, the [minimal closed set argument](minimal-closed-set-separation.md)
gives each point of $A$ an open neighbourhood whose closure misses $B$.
Refine the resulting cover of $A$ by a locally finite open family.
The union covers $A$, and its closure is the union of the individual
closures, so it misses $B$. $\blacksquare$
