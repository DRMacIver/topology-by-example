---
name: Changing a contractible summand
kind: general
concerns: {properties: [artinian, contractible, connected, path-connected, simply-connected, aspherical, weakly-contractible, abelian-fundamental-group, finite-fundamental-group, finitely-generated-fundamental-group, torsion-free-fundamental-group, acyclic, rationally-acyclic, trivial-first-homology, torsion-free-homology, finitely-generated-homology, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.ArtinianSpace.replace_component
---
## Statement

Let $S,A,B,Z$ be [Artinian](../properties/artinian.md) spaces with
$A,B,Z$ contractible. The spaces
$$
S\sqcup A,\qquad (S\times Z)\sqcup B,\qquad S\sqcup\{*\}
$$
agree on the [algebraic properties](artinian-finite-algebraic-retract.md)
of connectedness, homotopy groups and homology, including the
vanishing of the Euler characteristic.

## Proof

Contract $A$ and $B$ to points. On the first summand of the middle
space, contract $Z$ to a point while keeping the $S$ coordinate
fixed. These homotopies combine on the clopen pieces. In each case
the projection onto $S\sqcup\{*\}$ and the inclusion back are
homotopy inverses, so the induced maps identify components,
homotopy groups and homology. $\blacksquare$
