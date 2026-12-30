---
name: Weight and local character on a tree with marker coordinates
kind: general
concerns: {properties: [weight-at-most-c, countable-pi-character, first-countable]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.characters
---
## Statement

For the [marker construction](souslin-colours-realization.md)
with a second-countable colour space, the weight is $\aleph_1$.
At each point the character and the $\pi$-character are also
$\aleph_1$.

## Proof

There are at most $\aleph_1$ finite assignments of bits, and
these together with a countable colour basis give a basis.
It suffices to rule out a countable local $\pi$-base at any
point $x$.

Every nonempty open set contains a point distinct from $x$,
since there are [two disjoint dense sets](souslin-marker-disjoint-dense-gdelta.md).
Choose such a point from each member of a proposed countable
local $\pi$-base. The chosen set is closed, so its complement
is a neighbourhood of $x$ containing no member of the family. $\blacksquare$
