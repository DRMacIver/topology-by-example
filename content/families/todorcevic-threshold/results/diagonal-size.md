---
name: 'Size of the common-rank diagonal'
order: 4
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.cardinality_diagonal
---
## Statement

For $n\geq0$ write
$$
 r_\alpha=((0,\alpha),(1,\alpha),\ldots,(n,\alpha)),
 \qquad D_n=\{r_\alpha:\alpha<\Gamma\}\subseteq X_n^{n+1}.
$$
Then $|D_n|=\mathfrak b$.

## Proof

The map $\alpha\mapsto r_\alpha$ is onto $D_n$ by definition. Its first coordinate determines $\alpha$, so it is injective. $\blacksquare$
