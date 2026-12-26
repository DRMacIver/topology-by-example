---
name: Torsion in first integral homology
order: 2
status: lean
lean: TopologyByExample.OddCube.torsion
---
## Statement

The group $H_1(V;\mathbb Z)$ contains a nonzero element of finite order.

## Proof

The [clique condition](../cw-complex.md) makes $Z_\Gamma\to V$
a regular covering with [path-connected total space](../connected.md).
The covering group $G$ is abelian and every element squares to the
identity. The sign changes supported on $\{1,2\}$ and $\{0,1,3\}$
are distinct nonidentity elements, since the labels in each set
sum to zero. Thus $G$ is noncyclic. As the
[first Betti number](rational-homology.md) is one, apply the
[covering criterion for torsion](../../../theorems/noncyclic-abelian-cover-torsion.md).
$\blacksquare$
