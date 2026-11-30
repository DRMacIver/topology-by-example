---
name: A compact commutative group
status: lean
lean: TopologyByExample.Torus.compactSpace_isTopologicalGroup_comm
order: 1
---
## Statement

The torus $T^2$ is compact, and with the coordinatewise product
$(z, w)(z', w') = (zz', ww')$ of complex numbers it is a commutative topological
group: the group operations are continuous.

## Proof

The circle is [compact](../../circle/compact.md), and
[a product of two compact spaces is compact](../../../theorems/product-compact.md). The circle is a group
under multiplication of complex numbers, since $|zz'| = |z||z'|$ and
$|z^{-1}| = |z|^{-1}$, and the group is commutative. Multiplication
$(z, z') \mapsto zz'$ and inversion $z \mapsto z^{-1} = \overline{z}$ are continuous
on $S^1$, as restrictions of continuous maps of $\mathbb{C}$. The coordinatewise
operations on $T^2$ are then continuous because each coordinate is, and they are
commutative because each coordinate's are. $\blacksquare$
