---
name: Products of nonempty spaces reflect k₂-Hausdorff
kind: transfer
operator: product
clauses:
  - [~result.k2-hausdorff, arg1.k2-hausdorff]
  - [~result.k2-hausdorff, arg2.k2-hausdorff]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.SatX1.kTwoHausdorff_of_prod_left
lean_proof: "⟨fun h ↦ @TopologyByExample.SatX1.kTwoHausdorff_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.SatX1.kTwoHausdorff_of_prod_right X Y _ _ _ h⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is [$k_2$-Hausdorff](../properties/k2-hausdorff.md), then $X$ and $Y$ are both $k_2$-Hausdorff.

## Proof

Choose $y_0 \in Y$. Let $K$ be compact Hausdorff and $f, g : K \to X$ continuous. Then $z \mapsto (f(z), y_0)$ and $z \mapsto (g(z), y_0)$ are continuous maps into $X \times Y$ that agree at $z$ exactly when $f$ and $g$ do. Their coincidence set is closed, and it is $\{f = g\}$. The argument for $Y$ is the same, with a point of $X$ fixed. $\blacksquare$

Together with [the theorem for products](product-k2-hausdorff.md), a product of nonempty spaces is $k_2$-Hausdorff if and only if both factors are.
