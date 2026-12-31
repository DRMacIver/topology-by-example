---
name: 'Selection from first countability on closed separable subspaces'
kind: general
concerns:
  properties: [separable, first-countable, alpha-1, countable-tightness, strictly-frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.selection_of_separable
---
## Statement

Suppose every closed [separable](../properties/separable.md) subspace of
$X$ is [first countable](../properties/first-countable.md). Then $X$
has [$\alpha_1$](../properties/alpha-1.md). If $X$ also has
[countable tightness](../properties/countable-tightness.md), it is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Let $A_n$ be countably infinite sets converging to $x$, and put
$C=\overline{\{x\}\cup\bigcup_n A_n}$. Choose a decreasing local base
$(U_n)$ at $x$ in $C$. The set $\bigcup_n(A_n\cap U_n)$ omits only
finitely many points of each $A_n$. Outside any neighbourhood of $x$ only
finitely many of the $A_n$ contribute, and each contributes finitely many
points. This proves $\alpha_1$.

For strict Fréchet selection, suppose $x\in\overline{B_n}$ for every
$n$. By countable tightness choose countable $A_n\subseteq B_n$ with
$x\in\overline{A_n}$. Form $C$ and $(U_n)$ as before. A choice of
$x_n\in A_n\cap U_n$ converges to $x$. $\blacksquare$
