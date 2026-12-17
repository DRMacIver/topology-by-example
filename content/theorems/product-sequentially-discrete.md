---
name: A product of two nonempty spaces is sequentially discrete iff both factors are
kind: transfer
operator: product
rule: iff-all
property: sequentially-discrete
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.prod_sequentiallyDiscreteSpace_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [sequentially discrete](../properties/sequentially-discrete.md) if and only if both $X$ and $Y$ are sequentially discrete.

## Proof

If $X$ and $Y$ are sequentially discrete and $(x_n, y_n) \to (x, y)$ in $X \times Y$, then $x_n \to x$ in $X$ and $y_n \to y$ in $Y$, so both coordinate sequences are eventually constant and hence $(x_n, y_n)$ is eventually equal to $(x, y)$.

Conversely, if $X \times Y$ is sequentially discrete, fixing a point in each nonempty factor embeds $X$ and $Y$ as subspaces of $X \times Y$, so both factors are sequentially discrete. $\blacksquare$
