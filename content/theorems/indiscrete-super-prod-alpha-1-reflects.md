---
name: "Double-power-continuum indiscrete product reflects $\alpha_1$"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~result.alpha-1, arg1.alpha-1]
status: lean
lean: TopologyByExample.IndiscreteProd.alpha_of_prod
lean_proof: "fun h ↦ TopologyByExample.IndiscreteProd.alpha_of_prod (h := h)"
---
## Statement

If the [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X \times I_{2^{2^{\mathfrak{c}}}}$ is [$\alpha_1$](../properties/alpha-1.md),
then $X$ is $\alpha_1$.

## Proof

Fixing a point $i_0$ in the indiscrete factor embeds $X$ homeomorphically as the slice
$X \times \{i_0\} \subseteq X \times I_{2^{2^{\mathfrak{c}}}}$. Any family of countably infinite sets converging
to $x$ in $X$ pushes forward to a family converging to $(x, i_0)$ in $X \times I_{2^{2^{\mathfrak{c}}}}$; the
amalgamating set provided by $\alpha_1$ lies in their union and hence inside the slice,
so its preimage in $X$ witnesses $\alpha_1$ in $X$. $\blacksquare$
