---
name: The exceptional projective space obstructs asphericity
kind: general
concerns: {properties: [aspherical, cw-complex, compact]}
status: lean
lean: TopologyByExample.BlowUp.not_aspherical
---
## Statement

If the [blow-up](blow-up-side.md) of a compact Hausdorff space in
complex dimension $n\ge 2$ admits a CW structure, then the blow-up
is not aspherical.

## Proof

The exceptional fibre over $b(0)$ is $\mathbb{CP}^{n-1}$.
Its inclusion followed by the side projection to $\mathbb{CP}^n$
is the hyperplane inclusion, which induces an isomorphism
between the infinite cyclic groups in
[degree two](../families/complex-projective-spaces/results/homology.md).
Indeed one obtains $\mathbb{CP}^n$ from this hyperplane by
attaching a single cell of dimension $2n\ge 4$.

If the blow-up were aspherical, the inclusion of this
[simply connected](../families/complex-projective-spaces/values/simple.md)
manifold would be [nullhomotopic](aspherical-trivial-fundamental-group-map.md).
Its induced map on second homology would vanish, a contradiction.
$\blacksquare$
