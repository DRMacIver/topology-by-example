---
name: Antidiagonals are discrete
status: lean
lean: TopologyByExample.SorgenfreyLine.instDiscreteTopologyAntidiagonal
order: 3
references:
  - {source: steen-seebach-2e, locator: "Example 84"}
---
## Statement

For every $c \in \mathbb{R}$, the antidiagonal
$L_c = \{(x, y) : x + y = c\}$ is discrete in the subspace topology of
$\mathbb{S} \times \mathbb{S}$.

## Proof

Let $B \subseteq L_c$. [Every subset of $L_c$ is closed in the plane](subsets-of-antidiagonals-closed.md),
so $L_c \setminus B$ is closed in the plane, and hence closed in $L_c$. So $B$ is
open in $L_c$. As $B$ was arbitrary, $L_c$ is discrete. $\blacksquare$
