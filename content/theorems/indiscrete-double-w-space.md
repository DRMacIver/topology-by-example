---
name: "Indiscrete double preserves and reflects a $W$-space"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: w-space
status: lean
lean: TopologyByExample.IndiscreteProd.wSpace_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ has the property [a $W$-space](../properties/w-space.md)
if and only if $X$ does.

## Proof

Every neighbourhood of $(x, i)$ in $X \times I_2$ has the form $U \times I$ where $U$ is a neighbourhood of $x$ in $X$, and a sequence $(x_n, i_n)$ converges to $(x, i)$ if and only if $x_n \to x$. Winning strategies in Gruenhage's point-open convergence game therefore transfer directly in both directions. $\blacksquare$
