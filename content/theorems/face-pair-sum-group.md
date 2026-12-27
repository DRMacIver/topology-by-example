---
name: Adding the fundamental group of an order complex as a free factor
kind: general
concerns: {properties: [compact, connected, homogeneous, simply-connected]}
status: lean
lean: TopologyByExample.BlowUp.Around.Sum.pi
---
## Statement

Form $C=X\mathbin{\#}M$ as in the
[face complex retraction](face-pair-sum-retraction.md).
Suppose $X$ is compact, connected and homogeneous. Then for
$z\in C$, $x\in X$ and $p\in|P|$,
$$
\pi_1(C,z)\cong\pi_1(X,x)\ast\pi_1(|P|,p).
$$

## Proof

The interior of the marked disk gives a Euclidean chart of
dimension $d$. Homogeneity supplies such a chart at every
point of $X$, so connectedness implies path connectedness.
The [puncturing argument](face-pair-sum-homology.md) applies
to both $X$ and $M$, without using any homology hypothesis.
Both exteriors are therefore path connected.

Since $d\ge4$, the [connected sum formula](connected-sum-free-product.md)
gives the free product of the fundamental groups of $X$ and
$M$. The [first-face projection](../families/manifold-products/values/connected.md)
identifies the fundamental group of $M$ with the group of the
barycentric subdivision of $|P|$. Change of basepoint in the
path-connected realisation gives the stated isomorphism.
$\blacksquare$
