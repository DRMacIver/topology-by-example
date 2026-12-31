---
name: 'Adjoining points of countable character to an open subspace preserves the $\alpha$-properties'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, first-countable]
status: lean
lean: TopologyByExample.Alpha.open_countable_iff
---
## Statement

Let $U$ be an open subspace of $X$. Suppose every point of
$X\setminus U$ has a countable neighbourhood base in $X$.
Then each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md)
holds in $X$ if and only if it holds in $U$.

## Proof

The forward implication follows by
[heredity](alpha-properties-hereditary.md). Conversely, let $S_n$ be countably infinite sets converging to $x\in X$, pairwise
disjoint in the case of $\alpha_{1.5}$. If $x\in U$, each
$S_n\cap U$ omits only finitely many points of $S_n$. These traces
remain infinite and converge to $x$ in $U$. Disjointness is preserved
when required. Any amalgamation of the traces converges to $x$ in $X$
and satisfies the corresponding condition on the original sets.

If $x\notin U$, take a decreasing neighbourhood base $(V_n)$ at $x$.
The union of $S_n\cap V_n$ over all $n$ converges to $x$ and contains
all but finitely many points of every $S_n$, by the
[first countability argument](first-countable-implies-alpha-1.md).
This satisfies even $\alpha_1$. $\blacksquare$
