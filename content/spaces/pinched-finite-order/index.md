---
name: Pinched Hawaiian earring over a loop in the finite four-block space
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.EarringTorus.FiniteBase.acyclic
    lean_proof: TopologyByExample.EarringTorus.FiniteBase.acyclic.pathConnected.nonempty
lean:
  type: TopologyByExample.EarringTorus.FiniteBase.Example
  module: TopologyByExample.Spaces.EarringTorus.FiniteBase
forms:
  subject: the pinched earring over the finite four-block space
---
## Definition

Reverse the $161$-point order defining the
[four-block complex](../higman-four-block-complex/index.md)
and give the reversed order $K$ the upper set topology. Its order
complex has the same simplices as the original one, so comparison
with the realisation gives the same homotopy groups and homology.
In particular, its
[fundamental group](../higman-four-block-complex/abelian-fundamental-group.md)
contains a nonidentity element.

Choose a loop $a$ representing such an element and locally constant
outside a finite set of parameters. To see that this is possible,
subdivide the parameter interval of an essential loop so that each
subpath lies in a smallest open neighbourhood $\uparrow c$. Such a
finite subdivision exists by the Lebesgue number lemma. Replace
each subpath by a path taking
its initial value on the first half, its final value on the second
half and the value $c$ at the midpoint. This is continuous because
every neighbourhood of $c$ contains both endpoints. The replacement
is homotopic to the original subpath relative to its endpoints since
$\uparrow c$ is [contractible](../../theorems/alexandrov-implies-locally-contractible.md).

Write $I=[0,1]$ and let $E$ be the
[Hawaiian earring](../hawaiian-earring/index.md) with common point $o$.
Give the disjoint union
$$
K\sqcup(I\times I)\sqcup(I\times E)
$$
the following quotient. Write $c(r,t)$ and $d(t,z)$ for the images
of points in the second and third summands. Identify
$$
c(0,t)=a(t),\quad c(r,1)=c(r,0),\quad
d(t,o)=c(1,t),\quad d(1,z)=c(1,0).
$$
Write $b(t)=c(1,t)$ for the rim. The projection $p$ that fixes $K$
and sends $c(r,t)$ and $d(t,z)$ to $a(t)$ is continuous by the
quotient topology.

## Description

The space has [finitely many orbits](finitely-many-orbits.md)
and is [acyclic](acyclic.md). It is
[semilocally contractible](semilocally-contractible.md), although
the pinch $b(0)$ has
[no simply connected neighbourhood](weakly-locally-simply-connected.md).
