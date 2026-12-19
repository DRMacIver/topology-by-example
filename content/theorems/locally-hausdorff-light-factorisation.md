---
name: Light factorisation into locally Hausdorff spaces
kind: general
concerns:
  properties: [compact, t2, locally-hausdorff, totally-disconnected]
status: lean
lean: TopologyByExample.MonotoneLight.factorization_of_locallyHausdorff
---
## Statement

Let $A$ be [compact](../properties/compact.md) and [Hausdorff](../properties/t2.md)
and $X$ [locally Hausdorff](../properties/locally-hausdorff.md).
Every continuous map $f:A\to X$ factors as
$A\xrightarrow{p}Y\xrightarrow{q}X$ with $Y$ compact Hausdorff, $p$ a
continuous surjection with connected fibres and $q$ continuous with
[totally disconnected](../properties/totally-disconnected.md) fibres.

## Proof

Identify two points of $A$ if they belong to the same connected component
of a fibre of $f$. We show that this is a closed equivalence relation.

In the Vietoris space of compact subsets of $A$, consider the family of
connected compact sets on which $f$ is constant. Let $H$ lie in its closure.
Then $H$ is connected, since a separation would give disjoint open sets
covering $H$ and both meeting $H$. These conditions define a Vietoris
neighbourhood containing no member of the family.

Any two open sets in $X$ meeting $f(H)$ must intersect. Indeed, some
member of the family meets both inverse images and has constant image.
Thus each open Hausdorff neighbourhood in $X$ contains at most one
point of $f(H)$. The connected set $f(H)$ is discrete, so has at most
one point. This proves that the family is closed.

Points of $X$ are closed, so the components of fibres are compact. Hence
two points of $A$ are equivalent exactly when a member of our family
contains both. Membership in a compact set is a closed relation in the
product of $A$ and its Vietoris space, since points and disjoint compact
sets have disjoint open neighbourhoods. The Vietoris space is compact,
so projecting the triples consisting of two points and a member
containing both gives a closed relation.

The quotient $Y$ is therefore compact Hausdorff. The quotient map $p$
is closed with connected fibres, so it pulls connected sets back to
connected sets as in the [monotone–light factorisation](monotone-light-factorisation.md).
In particular, any nonempty connected subset of a fibre of the induced
map $q$ pulls back into one component of a fibre of $f$. It therefore
consists of a single point. $\blacksquare$
