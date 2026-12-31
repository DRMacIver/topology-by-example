---
name: Dense subspaces of infinite discrete cubes fail the F-space property
kind: general
concerns: {properties: [f-space, zero-dimensional]}
status: lean
lean: TopologyByExample.DenseCube.not_fSpace
---
## Statement

Let $I$ be infinite and $D$ a discrete space with at least two
points. No dense subspace $S$ of $D^I$ is an
[F-space](../properties/f-space.md).

## Proof

Fix $x\in S$ and distinct coordinates $i_0,i_1,\ldots$. Set
$$
A_n=\{y\in S:y(i_k)=x(i_k)\text{ for }k<n,\quad y(i_n)\ne x(i_n)\}.
$$
The $A_n$ are clopen and pairwise disjoint. The union of the
even layers and the union of the odd layers are therefore disjoint
cozero sets. Indeed, the sum of the indicators of the chosen layers
with weights $2^{-n-1}$ converges uniformly to a continuous function
whose nonzero set is exactly the union.

Every basic neighbourhood of $x$ fixes only finitely many coordinates.
Choose $n$ of the desired parity with $i_n$ outside that finite set.
Keep all of the prescribed values and all earlier $x(i_k)$, and
change $x(i_n)$. This specifies a nonempty open cylinder in the
cube, which meets $S$ by density. Thus $x$ lies in the closures of
both cozero sets. $\blacksquare$
