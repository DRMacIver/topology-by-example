---
name: Prescribing a continuous time near the edges of a spanning disk
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.Timed.relative
---
## Statement

Let $f$ be a homeomorphism of a metric space $X$ in
[prepared position](three-dimensional-prepared-disk.md)
with bound $N\ge3$. Write $D$ for the spanning disk and
$S$ for its boundary. Suppose
$$
 f(S)\cap D=f(D)\cap S=\varnothing.
$$
For any continuous $c,d:X\to\mathbb R$ there are neighbourhoods
$U$ of $D$ and $V$ of $S$ and a continuous $r:X\to\mathbb R$ with
$$
 r(f(x))=r(x)+c(x)\quad(x\in U),\qquad r(x)=d(x)\quad(x\in V).
$$
In particular $r$ can increase by one at each step starting
near $D$ and vanish near both edges.

## Proof

The disk and both edges are compact. Among any four consecutive
terms of an orbit at least one lies outside $D$. Since $f$ and
$f^{-1}$ both carry $S$ off $D$, apply the
[prescribed increment theorem](continuous-orbit-increments.md)
with $K=D$ and $A=S$. $\blacksquare$
