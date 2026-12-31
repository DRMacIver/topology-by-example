---
name: 'The $\alpha$-properties off points of countable character'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, first-countable]
status: lean
lean: TopologyByExample.Alpha.open_countable_iff
---
## Statement

Let $U$ be an open subspace of $X$. Suppose every point of
$X\setminus U$ has a countable neighbourhood base in $X$.
For each $k\in\{1,1.5,2,3,4\}$, $X$ has $\alpha_k$ if and only if
$U$ does.

## Proof

The forward implication follows by
[heredity](alpha-properties-hereditary.md). Conversely, consider
eligible sets $S_n$ converging to $x\in X$. If $x\in U$, each
$S_n\cap U$ omits only finitely many points of $S_n$. These traces
remain infinite and converge to $x$ in $U$. Disjointness is preserved
when required. Any amalgamation of the traces converges to $x$ in $X$
and satisfies the corresponding condition on the original sets.

If $x\notin U$, take a decreasing neighbourhood base $(V_n)$ at $x$.
The union of $S_n\cap V_n$ over all $n$ converges to $x$ and contains
all but finitely many points of every $S_n$, by the
[first countability argument](first-countable-implies-alpha-1.md).
This satisfies even $\alpha_1$. $\blacksquare$
