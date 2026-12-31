---
name: 'Selecting in a subspace containing almost all of each row'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.of_embedding_at
---
## Statement

Let $\alpha_k$ be one of the properties [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md).
Let $(S_n)_n$ be a sequence of
countably infinite subsets of $X$ converging to $x$, pairwise disjoint
if $k=1.5$. Suppose a subspace $Y$ with $\alpha_k$ contains $x$ and
all but finitely many points of each $S_n$. Then there is a countably
infinite $A\subseteq\bigcup_n S_n$ converging to $x$ in $X$ and meeting
the requirements of $\alpha_k$ for the original family.

## Proof

Use $S_n\cap Y$ in $Y$. These sets are still countably infinite and
converge to $x$ in the subspace, with any required disjointness
preserved. The witnessing set $A$ supplied by $\alpha_k$ in $Y$
also converges to $x$ in $X$. Each nonempty or infinite intersection
remains so in the full row. Each finite remainder gains at most the
finitely many omitted points of that row.
$\blacksquare$
