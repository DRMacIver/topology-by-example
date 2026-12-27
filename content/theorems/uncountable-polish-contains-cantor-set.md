---
name: The perfect set theorem for Polish spaces
kind: implication
hypotheses: [separable, completely-metrizable, ~countable]
conclusion: contains-cantor-set
status: lean
lean: TopologyByExample.ContainsCantorSet.of_polish
---
## Statement

Every [uncountable](../properties/countable.md) [Polish space](../properties/polish.md) [contains a Cantor set](../properties/contains-cantor-set.md).

## Proof

Use a compatible complete metric. In the complement of the union
of all countable basic open sets, every nonempty relatively open
set is uncountable. Indeed, the union removed is countable by second
countability, and every open set meeting the remainder was uncountable.

In this nonempty closed remainder construct a binary tree of nonempty
relative open balls. Inside each ball choose two balls with disjoint
closures contained in the parent, taking the diameters at level $n$
at most $2^{-n}$. Use the entire remainder as the initial parent.
The nested closures on a branch determine a unique point by completeness.
Disjointness separates the branch points and the diameter bounds give
continuity. The resulting continuous injection of a compact space into
a Hausdorff space is an embedding. $\blacksquare$
