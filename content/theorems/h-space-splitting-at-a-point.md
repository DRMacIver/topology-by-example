---
name: Splitting a compact connected CW H-space of Euler characteristic zero at a point
kind: general
concerns: {properties: [compact, connected, cw-complex, h-space, euler-characteristic-zero, contractible, rationally-acyclic]}
status: lean
lean: TopologyByExample.CWComplexes.hSpace_splitting
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[connected](../properties/connected.md)
[CW-complex](../properties/cw-complex.md) admitting an
[H-space structure](../properties/h-space.md), with
[Euler characteristic zero](../properties/euler-characteristic-zero.md).
Suppose $X=A\cup B$ where $A,B$ are closed subspaces, each a
CW-complex, meeting in just one point.

Both $A$ and $B$ admit H-space structures. Exactly one is
[contractible](../properties/contractible.md). The other has Euler
characteristic zero and is not
[rationally acyclic](../properties/rationally-acyclic.md).

## Proof

The wedge formed at the common point maps continuously and bijectively
onto $X$, hence homeomorphically by compactness and the Hausdorff
property. The space $X$ is
[path connected](cw-complex-connected-implies-path-connected.md).
So are both summands since each is a retract. Thus
[both inherit H-space structures](h-space-wedge-summands.md).

A contractible summand has Euler characteristic $1$, and a
[noncontractible summand has Euler characteristic zero](cw-compact-connected-h-space-not-contractible-implies-euler-zero.md).
But [additivity at the common point](compact-cw-wedge-euler.md)
gives $\chi(A)+\chi(B)=1+\chi(X)=1$. Hence one summand has each
value. A rationally acyclic space has Euler characteristic $1$,
so the summand of Euler characteristic zero has nonzero reduced
rational homology. $\blacksquare$
