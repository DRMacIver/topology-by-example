---
name: Vanishing first homology in nodec spaces
kind: implication
hypotheses: [nodec, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.NodecSpace.finite_pi1
---
## Statement

A [nodec](../properties/nodec.md) space with
[trivial first homology](../properties/trivial-first-homology.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

The first homology of each path component is a direct summand
of the first homology of the whole space, since singular chains
split over path components. Thus each fundamental group has trivial
abelianisation by the degree-one Hurewicz theorem. But each group
is [free](nodec-free-fundamental-groups.md), and its abelianisation
is free abelian on the same basis. That basis must be empty,
so each group is trivial. $\blacksquare$
