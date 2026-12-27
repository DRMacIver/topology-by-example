---
name: 'Weight and cofinal families of countable sets'
order: 19
status: lean
lean: TopologyByExample.Leptin.weight_test
---
## Statement

For an infinite cardinal $\kappa$, the weight of $Y$ is at most
$\kappa$ precisely when there is a family of at most $\kappa$
countable subsets of $I$ cofinal under inclusion.

## Proof

*A cofinal family bounds the weight.* Use $W(x,R,A)$ for all $x$,
all finite $R$ and all $A$ in the family. These form a base by
cofinality. For each $A$ there are countably many possibilities,
because there are countably many $R$ and only finitely many
occupied cells in each such test.

*A base bounds the size of a cofinal family.* At a fixed point $x$
choose inside each base neighbourhood of $x$ a basic set
$W(y,R,A)$, recording $A$. To see cofinality take any countable
$K\subseteq I$ and any row $j$. Choose a base neighbourhood inside
$W(x,\{j\},K)$. Its chosen test must include $K$ among the
columns, since changing a cell at an untested column in row $j$
would preserve the chosen test. $\blacksquare$
