---
name: Countable compactness of the tower partitions
order: 12
status: lean
when: [partitions]
lean: TopologyByExample.TwoSidedGap.Data.countablyCompactSpace_iff_towerNumber_eq
---
## Statement

Suppose $A_0=B_0=\varnothing$ and $A_\alpha\cup B_\alpha=H_\alpha$ for
every $\alpha>0$. Then $X$ is countably compact if and only if
[the tower number is $\aleph_1$](../../../axioms/tower-number-aleph-one.md).

## Proof

*If $\mathfrak t=\aleph_1$.* The [existence argument](existence.md) gives
capture for every such partition, so $X$ is
[countably compact](capture.md).

*If $X$ is countably compact.* Then the [capture criterion](capture.md)
gives a capturing gap. This [forces $\mathfrak t=\aleph_1$](existence.md).
$\blacksquare$
