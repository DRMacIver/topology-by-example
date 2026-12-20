---
property: fixed-point-property
value: true
status: lean
lean: TopologyByExample.TorsionPrisms.fpp
lean_proof: "TopologyByExample.TorsionPrisms.fpp m o"
---
For $Y=K,D,K\times T$ the space is a
[rationally acyclic](rational.md) [compact](compact.md)
[CW-complex](cw.md), so the
[fixed-point theorem for such complexes](../../../theorems/cw-compact-rationally-acyclic-implies-fixed-point-property.md)
applies.

For $Y=K\times P$, the [deformation retraction](../index.md) and
projection to $P$ induce an isomorphism on rational cohomology by
Künneth, since $K$ has the rational homology of a point. This preserves
cup products, so the ring is
[$\mathbb Q[u]/(u^3)$ with $u$ of degree two](../../../spaces/complex-projective-plane/fixed-point-property.md).
A continuous self-map sends $u$ to $du$ for some $d\in\mathbb Q$, hence
$u^2$ to $d^2u^2$. The alternating sum of traces on cohomology is
$$
1+d+d^2=(d+1/2)^2+3/4>0.
$$
The Lefschetz fixed-point theorem gives a fixed point on this compact
CW-complex. $\blacksquare$
