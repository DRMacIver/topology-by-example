---
name: Every d-space that is a P-space is well-filtered
kind: implication
hypotheses: [d-space, p-space]
conclusion: well-filtered
status: lean
lean: TopologyByExample.wellFilteredSpace_of_dSpace_of_pSpace
---
## Statement

Every [$d$-space](../properties/d-space.md) that is a
[P-space](../properties/p-space.md) is
[well-filtered](../properties/well-filtered.md).

## Proof

Let $K$ be a compact subspace. Every point of $K$ lies above some closed
point of $K$ in the specialisation order. Indeed, the closure in $K$ of
a singleton contains a minimal nonempty closed subset, which is a singleton
since $K$ is $T_0$. Such a minimal set exists by compactness and Zorn's
lemma, since a decreasing chain of nonempty closed subsets has nonempty
intersection.

There are only finitely many closed points in $K$. Otherwise choose a
sequence of distinct ones. Compactness gives a cluster point. A tail of
the sequence misses this point, and the complement in $K$ of the entire
tail is open since [subspaces of P-spaces are P-spaces](p-space-subspace.md).
This contradicts clustering.

Now give the ambient space the finer topology of all upper sets. The
set $K$ stays compact since an open cover only has to cover its finitely
many minimal points. Let a nonempty filtered family of compact saturated
sets each meet a closed set $F$ of the original space.

In the finer topology $F$ is still closed. Choose a minimal closed
subset $A$ of $F$ meeting every member of the family. Zorn's lemma
applies again, since each compact member still meets the intersection
of any decreasing chain of such sets. If $A$ were the union of two
proper closed subsets, each would miss some member of the family.
By filteredness a single member would miss both, a contradiction.

Thus $A$ is irreducible. It is directed since the principal upper sets of
any two points of $A$ are open and meet $A$, so their intersection meets
$A$ as well.

Returning to the original topology, the $d$-space property puts the
supremum of $A$ in its closure, hence in $F$. It belongs to every member
of the family by saturation. This proves well-filteredness. $\blacksquare$
