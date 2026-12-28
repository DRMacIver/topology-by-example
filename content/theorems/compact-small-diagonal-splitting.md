---
name: Splitting uncountable sets in compact spaces with a small diagonal
kind: general
concerns:
  properties: [compact, small-diagonal, countable]
status: lean
lean: TopologyByExample.SmallDiagonal.split_uncountable
---
## Statement

In a [compact](../properties/compact.md) space with a
[small diagonal](../properties/small-diagonal.md), each uncountable
set $A$ contains two uncountable subsets with disjoint closures.

## Proof

Partition $A$ into pairs and order each pair. There are uncountably
many ordered pairs, all off the diagonal. Select an uncountable
subfamily $T$ whose closure misses the diagonal.

For each $x$, the complement of $\overline T$ contains a product
neighbourhood of $(x,x)$. Intersecting the two factors gives an open
neighbourhood $U_x$ of $x$ with $U_x^2$ disjoint from $T$.
Take a finite subcover by these neighbourhoods.

There are only finitely many ways a first coordinate can belong
to members of this cover. Keep uncountably many pairs with the
same membership pattern on their first coordinates. Let $B$ and $C$
be their respective sets of first and second coordinates.
Both are uncountable. A cover member meeting $B$ contains all of $B$,
so misses $C$ since its square misses $T$. Every point thus has a
neighbourhood missing one of $B,C$, and the two closures are disjoint.
$\blacksquare$
