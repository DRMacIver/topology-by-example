---
name: Hereditary collectionwise normality from a base with nested intersections
kind: general
concerns: {properties: [hereditarily-collectionwise-normal, collectionwise-normal, strongly-collectionwise-normal]}
status: lean
lean: TopologyByExample.StrongLocalNested.hereditary_of_nested
---
## Statement

Every space with a base in which any two intersecting members are comparable
by inclusion is [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md).

## Proof

Intersecting the basic sets with a subspace gives a base there with
the same property. In that subspace each neighbourhood $R$ of the diagonal
contains a [smaller diagonal neighbourhood](nested-base-diagonal.md)
$S$ which is an equivalence relation. Hence $S\circ S\subseteq R$.
The subspace is [strongly collectionwise normal](../properties/strongly-collectionwise-normal.md)
and therefore [collectionwise normal](strongly-collectionwise-normal-implies-collectionwise-normal.md).

Explicitly, given a discrete family of closed sets, enlarge each member
by taking the union of the basic open sets that meet it and no other
member. Discreteness ensures these unions cover the respective members.
If basic sets chosen for distinct members met, one would contain the
other and thus meet both members, a contradiction. $\blacksquare$
