---
name: The two-pole extension of a finite discrete space is aspherical
kind: transfer
operator: two-pole-extension
clauses:
  - [~arg1.finite, ~arg1.discrete, result.aspherical]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.TwoPoleExtension.asphericalSpace_of_finite_discrete
lean_proof: "fun _ _ ↦ TopologyByExample.TwoPoleExtension.asphericalSpace_of_finite_discrete"
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) of a nonempty finite [discrete](../properties/discrete.md) space is [aspherical](../properties/aspherical.md).

## Proof

Let $X$ be the space and let $T$ be its two-pole extension. By [McCord's theorem](../glossary/order-complex-and-beat-points.md), the finite $T_0$ space $T$ is weakly homotopy equivalent to the order complex of its specialisation order. In this order each point of $X$ is comparable with both poles, and there are no other comparabilities between distinct points. The order complex is therefore a graph, with two vertices for the poles and one edge path of length two between them for each point of $X$. It is connected because $X$ is nonempty. The universal cover of a connected graph is a tree, which is contractible, so the higher homotopy groups of a graph vanish. Hence those of $T$ vanish. $\blacksquare$
