---
name: Pinched Hawaiian earring over a loop in the Higman complex
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.EarringTorus.Example.pathConnected
    lean_proof: TopologyByExample.EarringTorus.Example.pathConnected.nonempty
lean:
  type: TopologyByExample.EarringTorus.Example
  module: TopologyByExample.Spaces.EarringTorus.Example
forms:
  subject: the pinched Hawaiian earring over a loop in the Higman complex
---
## Definition

Let $K$ be the [four-block Higman complex](../higman-four-block-complex/index.md).
Choose a loop $a$ in $K$ representing a nonidentity element of its
[fundamental group](../higman-four-block-complex/abelian-fundamental-group.md).
Let $E$ be the [Hawaiian earring](../hawaiian-earring/index.md) with common point $o$.

Put $I=[0,1]$. Form the quotient $X$ of
$$
K\sqcup (I\times I)\sqcup (I\times E).
$$
Write $c(r,t)$ and $d(t,z)$ for the images of $(r,t)$ in the second summand
and $(t,z)$ in the third. Impose the identifications
$$
c(0,t)=a(t),\quad c(r,1)=c(r,0),\quad
d(t,o)=c(1,t),\quad d(1,z)=c(1,0).
$$
Thus the square becomes a collar attached to $K$ along $a$.
Its outer rim $b(t)=c(1,t)$ carries a copy of $E$ at each $t<1$.
At $t=1$ the entire earring collapses to $b(0)$.

The projection $p:X\to K$ fixes $K$ and sends both $c(r,t)$ and $d(t,z)$ to $a(t)$.
It is continuous by the quotient topology.

## Description

The space is [semilocally contractible](semilocally-contractible.md).
Every neighbourhood of $b(0)$ contains
[whole circles](../hawaiian-earring/results/circles-converge.md) of the initial
earring. They contract in $X$ by moving to $t=1$, yet
[no neighbourhood of $b(0)$ is simply connected](weakly-locally-simply-connected.md).
