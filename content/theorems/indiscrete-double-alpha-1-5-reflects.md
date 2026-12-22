---
name: "Indiscrete double reflects $\alpha_{1.5}$"
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.alpha-1-5, arg1.alpha-1-5]
status: lean
lean: TopologyByExample.IndiscreteProd.alpha_of_prod
lean_proof: "fun h ↦ TopologyByExample.IndiscreteProd.alpha_of_prod (h := h)"
---
## Statement

If the [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ is [$\alpha_{1.5}$](../properties/alpha-1-5.md),
then $X$ is $\alpha_{1.5}$.

## Proof

Fixing a point $i_0$ in the indiscrete factor embeds $X$ homeomorphically as the slice
$X \times \{i_0\} \subseteq X \times I_2$. Any family of countably infinite sets converging
to $x$ in $X$ pushes forward to a family converging to $(x, i_0)$ in $X \times I_2$; the
amalgamating set provided by $\alpha_{1.5}$ lies in their union and hence inside the slice,
so its preimage in $X$ witnesses $\alpha_{1.5}$ in $X$. $\blacksquare$
