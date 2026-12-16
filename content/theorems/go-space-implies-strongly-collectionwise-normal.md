---
name: 'Generalized ordered spaces are strongly collectionwise normal'
kind: implication
hypotheses: [go-space]
conclusion: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.LocallyOrderableSpace.strongCollectionwise
cross_ids:
  pi-base: [T000822]
---
## Statement

Every generalized ordered space is strongly collectionwise normal.

## Proof

Given a neighbourhood $R$ of the diagonal, cover the space by open
convex sets whose squares lie in $R$. Call two points linked if a
cover member contains both. Choose a maximal set $D$ of pairwise
unlinked points, using the fact that unions of chains preserve this
property. The stars of the points of $D$ cover the space.

Each original cover member $W$ meets at most three of these stars.
It contains at most one point of $D$. Of the points of $D$ below
$W$, at most one can be linked to a point of $W$, since a convex
set linking a lower point to $W$ would also contain any intervening
point. The same holds above $W$.

For each $d\in D$ split its star into three open sets, taking its
parts strictly below and above $d$ and one original cover member
containing $d$. This is a locally finite open cover $(U_i)$, and each
$U_i$ has square in $R$. Indeed, two points on the same side of $d$
lie together in any convex set linking the farther one to $d$.

The space is normal, so by the shrinking lemma take a closed cover
$F_i\subseteq U_i$. Put $(x,y)\in S$ when for each $i$, membership
of either point in $F_i$ forces the other to lie in $U_i$.
Around each point take a neighbourhood meeting only finitely many
$U_i$, intersect with those containing the point, and remove the
remaining corresponding $F_i$. The square of the resulting neighbourhood
lies in $S$. Finally, if $(x,y),(y,z)\in S$, take $i$ with $y\in F_i$.
Then $x,z\in U_i$, so $(x,z)\in R$.
$\blacksquare$
