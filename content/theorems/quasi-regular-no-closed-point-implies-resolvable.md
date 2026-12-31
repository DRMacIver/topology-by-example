---
name: Quasi-regular spaces without closed points are resolvable
kind: implication
hypotheses: [quasi-regular, ~has-closed-point]
conclusion: resolvable
status: lean
lean: TopologyByExample.QuasiRegularSpace.resolvable_of_noClosed
---
## Statement

Every [quasi-regular](../properties/quasi-regular.md) space without
[closed points](../properties/has-closed-point.md) is
[resolvable](../properties/resolvable.md).

## Proof

Give the same set the topology whose open sets are the lower sets of
the original [specialisation preorder](../glossary/specialisation-preorder.md).
The least neighbourhood of $x$ in this topology is the original closure
$\overline{\{x\}}$. It contains a point other than $x$. Thus the new
topology has no isolated points and has a one-element local
[$\pi$-base](../properties/countable-pi-character.md) at each point.
It therefore admits [two disjoint dense sets](countable-pi-character-crowded-implies-resolvable.md).

By quasi-regularity each nonempty open set in the original topology
contains a nonempty closed set, the closure of a suitable open set.
This closed set is a lower set, so both dense sets meet it. Hence they
are dense in the original topology as well. $\blacksquare$
