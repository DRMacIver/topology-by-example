---
name: Adding the pair manifold around a rationally acyclic complex
kind: general
concerns: {properties: [rationally-acyclic, compact, topological-manifold]}
status: lean
lean: TopologyByExample.BlowUp.Around.Sum.homology
---
## Statement

Form $C=X\mathbin{\#}M$ as in the
[face complex retraction](face-pair-sum-retraction.md).
If $X$ is compact and $|P|$ is rationally acyclic, then
$$
H_j(C;\mathbb Q)\cong H_j(X;\mathbb Q)\qquad(j>0).
$$

## Proof

The [ambient sphere decomposition](blow-up-around-order.md)
gives $M$ the rational homology of $S^d$. The pair manifold
is [path connected](../families/manifold-products/values/connected.md)
and has [charts of dimension $d$](../families/manifold-products/values/homogeneous.md).
Removing the centre of a top simplex leaves it path connected.
Indeed each remaining point can be joined to the punctured
simplex along an initial part of a path to the centre. The
punctured simplex itself is path connected since $d\ge2$.
Deforming radially to the boundary shows that the exterior
is path connected. Apply the [homology sphere formula](connected-sum-homology-sphere.md)
over $\mathbb Q$. $\blacksquare$
