---
name: The extra infinite cyclic summand in first homology
status: lean
lean: TopologyByExample.BlowUp.Examples.CircleHandle.firstHomology
order: 2
---
## Statement

The first integral homology of $T$ satisfies
$$
H_1(T;\mathbb Z)\cong H_1(|P|;\mathbb Z)\oplus\mathbb Z.
$$

## Proof

The [fundamental group](fundamental-group.md) is the free product
of the groups of $|P|$ and the circle. These spaces and $T$ are
[path connected](../values/connected.md), so
[first homology splits](../../../theorems/free-product-first-homology.md).
The circle contributes the abelianisation of $\mathbb Z$, which
is $\mathbb Z$. $\blacksquare$
