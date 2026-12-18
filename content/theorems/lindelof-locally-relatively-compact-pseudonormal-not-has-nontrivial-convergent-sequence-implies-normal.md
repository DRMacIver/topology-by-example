---
name: Normality for pseudonormal locally relatively compact Lindelöf spaces with no injective convergent sequence
kind: implication
hypotheses: [lindelof, locally-relatively-compact, pseudonormal, ~has-nontrivial-convergent-sequence]
conclusion: normal
status: lean
lean: TopologyByExample.MinimalSeparation.local_sequence
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md) space with
[no injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [Lindelöf](../properties/lindelof.md) and [locally relatively compact](../properties/locally-relatively-compact.md).
Then it is [normal](../properties/normal.md).

## Proof

Any injective sequence inside an infinite indistinguishability class would converge to every point of the class.
Each point has a closed compact neighbourhood containing its closure,
so the point closure is compact.

For disjoint closed sets $A,B$, the [minimal closed set argument](minimal-closed-set-separation.md)
gives each point of $A$ an open neighbourhood whose closure misses $B$.
Do the same with $A,B$ interchanged. As closed subspaces are Lindelöf,
take countable subcovers $U_n$ of $A$ and $V_n$ of $B$. Remove the
closures of $V_0,\ldots,V_n$ from $U_n$, and symmetrically remove
the closures of $U_0,\ldots,U_n$ from $V_n$. The two resulting unions
are disjoint open neighbourhoods. $\blacksquare$
