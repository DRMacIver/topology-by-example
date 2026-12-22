---
name: Homeomorphisms of spaces with chains attached at incomparable marks
kind: general
concerns:
  properties: [artinian, t0, rigid, homeomorphism-fixed-point-property,
    nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.ChainAttachment.symmetries
---
## Statement

In the [chain attachment](artinian-chain-attachments.md) let the
marks be distinct and pairwise incomparable. Suppose every
homeomorphism of $X$ permutes the marks, and every homeomorphism
of $Y$ preserves $X$.

Restriction gives an isomorphism between the two homeomorphism
groups. Under this isomorphism the stabiliser of each point of the
$i$th chain is the stabiliser of $a_i$. In particular the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
and [nontriviality of all point stabilisers](../properties/nontrivial-point-stabilizers.md)
agree between $X$ and $Y$.

## Proof

Extend a homeomorphism of $X$ by sending the chain of each mark in
order to the chain of its image. The description of open sets shows
this is a homeomorphism of $Y$.

A homeomorphism fixing $X$ pointwise must preserve each chain.
Indeed, the first point of the $i$th chain specialises to $a_i$,
and no point of another chain does, by incomparability of the marks.
All other points on that chain specialise from its first point.
An order automorphism of a finite chain is the identity, proving
uniqueness of extension. It follows that the stabilisers agree as
claimed, and any homeomorphism fixing a new point also fixes its mark.
