---
name: Rigid parameter space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.Gate.rigid_nontrivial}
lean:
  type: TopologyByExample.GateRigid.B
  module: TopologyByExample.Spaces.GateRigid.Space
forms:
  subject: the rigid parameter space
---
## Definition

Put $P=[0,\infty)^{\mathbb N}$ and $M=S^1\times\mathbb C$.
In $M$ distinguish the circle
$$
L=\{(z^2,z): z\in S^1\}.
$$
Use the countable index set $J=\mathbb N\times\mathbb Q\times
\mathbb Q\times\mathbb N$. A point of the **rigid parameter space**
$B\subseteq P\times M^J$ consists of a parameter $x\in P$ and
coordinates $m_j$ satisfying
$$
m_{(i,a,b,k)}\in
\begin{cases}
M & a\le x_i\le b,\\
L & \text{otherwise}.
\end{cases}
$$
Give $B$ the subspace topology. Write $p:B\to P$ for the projection.
It has a section $s$ given by setting every $m_j=(1,1)$.

## Description

Each restriction is repeated infinitely often. A neighbourhood of
$s(x)$ can control only finitely many copies, leaving entire
test circles free in all the others. On each such circle the first
coordinate winds twice. The resulting [homotopy test](../../theorems/rigid-parameter-section.md)
forces the parameters along the section to stay fixed under any
deformation of the identity. This is the rigidity used in the
[gate space](../gate-space/index.md).

In fact deformations of the identity map
[each parameter fibre](../../theorems/rigid-parameter-fibres.md)
into itself, and a homotopy
equivalence [acts on the parameters by a homeomorphism](../../theorems/rigid-parameter-equivalences.md).
Points can still move within their fibres. A
[simultaneous rotation](results/fixed-point-free.md) moves every
point and is homotopic to the identity.

At the zero parameter infinitely many whole cylinders are available.
Reading their first coordinates gives a [retraction onto a countable
torus](../../theorems/rigid-parameter-torus.md).
