---
name: Products of nonempty spaces reflect weak Hausdorff
kind: transfer
operator: product
clauses:
  - [~result.weak-hausdorff, arg1.weak-hausdorff]
  - [~result.weak-hausdorff, arg2.weak-hausdorff]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.SatX1.weakHausdorff_of_prod_left
lean_proof: "⟨fun h ↦ @TopologyByExample.SatX1.weakHausdorff_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.SatX1.weakHausdorff_of_prod_right X Y _ _ _ h⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is [weak Hausdorff](../properties/weak-hausdorff.md), then $X$ and $Y$ are both weak Hausdorff.

## Proof

Choose $y_0 \in Y$, and let $g : K \to X$ be a continuous map from a compact Hausdorff space. The map $z \mapsto (g(z), y_0)$ is continuous into $X \times Y$, so its image is closed. The map $e : x \mapsto (x, y_0)$ is continuous and the image of $g$ is the preimage under $e$ of that closed set, since $(x, y_0)$ lies in it exactly when $x = g(z)$ for some $z$. So the image of $g$ is closed. The argument for $Y$ is the same. $\blacksquare$

Together with [the theorem for products](product-weak-hausdorff.md), a product of nonempty spaces is weak Hausdorff if and only if both factors are.
