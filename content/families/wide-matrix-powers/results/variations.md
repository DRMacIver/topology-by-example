---
name: Choosing the rows with finite variations
order: 6
status: lean
lean: TopologyByExample.WideLindelof.exists_matrix_with_variations
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md) there is a
matrix satisfying the [two row conditions with finite variations](../index.md).

## Proof

List all triples consisting of a realizable condition, a height and
a finite collection of cones at that height. As in the
[simultaneous construction](recursion.md), $\omega_1$ stages suffice.
List the countable families of single conditions as well.

At a stage with triple $(p,a,\mathcal F)$ consider all permutations
of the columns toggling membership of $a$ within a subcollection of
$\mathcal F$. Each permutation is an involution carrying cones to
cones. It fixes as sets all cones of height at most $a$. On a cone
of greater height the decision to toggle is constant, so its image
is again a cone of that height.

Transform every earlier family of conditions by each of these finitely
many permutations, moving each prescribed bit to the image cone.
Choose a row realizing $p$ and deciding the resulting countably many
families, by successive extensions as in the [recursion](recursion.md).
List the row and all its variations. Each variation decides every
earlier original family, since its permutation preserves realization
and incompatibility after transforming the conditions.

These finite groups of rows can be listed in order type $\omega_1$.
For each original family only countably many rows were listed too early
for the decision requirement. The identity variation realizes the seed
at each stage. $\blacksquare$
