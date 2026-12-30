---
name: 'Lindelöf subspaces of a measure refinement'
kind: general
concerns:
  properties: [countable-extent, lindelof, hereditarily-lindelof, hurewicz]
status: lean
lean: TopologyByExample.BooleanSierpinski.classification
references:
  - {source: tall-1976-density-topology, locator: "Theorem 4.2, p. 281, and p. 282", note: "hereditarily Lindelöf subspaces of the density topology and of Scheinberg's extremally disconnected enlargement"}
---
## Statement

Let $Y$ be a subspace of the
[measure refinement](measure-traces-closures.md) of any set of
finite outer measure. The following are equivalent.

1. $Y$ has [countable extent](../properties/countable-extent.md).
2. $Y$ meets each Lebesgue null set in a countable set.
3. Every subspace of $Y$ is [Hurewicz](../properties/hurewicz.md).
4. $Y$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).
5. $Y$ is [Lindelöf](../properties/lindelof.md).
6. $Y$ is Hurewicz.

## Proof

Every subset of $Y$ of outer measure zero is
[closed and discrete](measure-traces-null.md), giving the first
implication.

For the second, lift open covers of an arbitrary subspace of $Y$
to open families in the full space. The
[finite selection theorem](measure-traces-finite-selections.md)
gives finite selections covering each common point from some row
on, except for a null set. Its intersection with the subspace is
countable. In row $k$ enlarge the finite choice by covering the
first $k$ exceptional points. This proves the third condition.

Every Hurewicz space is [Menger](hurewicz-implies-menger.md) and hence
[Lindelöf](menger-implies-lindelof.md), so the third condition gives
the fourth and sixth, and either of those gives the fifth. Finally
[Lindelöf spaces have countable extent](lindelof-implies-countable-extent.md). $\blacksquare$
