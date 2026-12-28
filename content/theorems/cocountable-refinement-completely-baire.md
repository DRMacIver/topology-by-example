---
name: Countable deletions preserve complete Baireness in T₁ spaces
kind: transfer
operator: cocountable-refinement
clauses:
  - [~arg1.t1, ~arg1.completely-baire, result.completely-baire]
status: lean
lean: TopologyByExample.CocountableRefinement.completelyBaire
lean_proof: 'fun ht h ↦ @TopologyByExample.CocountableRefinement.completelyBaire X t ht h'
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
$X^*$ of a [completely Baire](../properties/completely-baire.md)
[$T_1$](../properties/t1.md) space $X$ is completely Baire.

## Proof

Suppose that a closed subspace $F$ of $X^*$ fails to be Baire.
By the [open subspace criterion](baire-of-open-second-category.md)
some nonempty open subspace $U$ of $F$ is meagre in itself.
In particular $U$ [has no isolated points](isolated-point-implies-second-category.md).

If an ordinary open set meets $U$, it meets it in uncountably many points.
Otherwise deleting all but one of the points of intersection would
isolate that point in $U$. Consequently $U$ has the same closure $S$
in $X$ and in $X^*$. Indeed, a neighbourhood in $X$ of any point of $S$
still meets $U$ after any countable deletion. Also $S$ has no isolated
point in the original topology, since $U$ is dense in it.

In the original topology $S$ is Baire by complete Baireness of $X$.
The [refinement theorem for crowded Baire spaces](cocountable-refinement-baire.md)
makes $S^*$ Baire too. This is exactly the subspace topology on $S$
from $X^*$, since a countable deletion in $S$ can be made in $X$
and conversely a countable deletion in $X$ removes only countably
many points of $S$. Now $U\subseteq S\subseteq F$ makes $U$ open
in $S^*$. It is therefore Baire and of
[second category](baire-nonempty-implies-second-category.md),
a contradiction. $\blacksquare$
