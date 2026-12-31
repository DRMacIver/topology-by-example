---
name: 'Testing strong Fréchet–Urysohn selection on finite subproducts'
kind: general
concerns:
  properties: [alpha-4, frechet-urysohn, strongly-frechet-urysohn]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.strong_of_finite_subproducts
---
## Statement

Let $X=\prod_{i\in I}X_i$ be a countable product with
[$\alpha_4$](../properties/alpha-4.md). If all finite subproducts
are [Fréchet–Urysohn](../properties/frechet-urysohn.md), then $X$
is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

Let $A_n$ be decreasing sets with $x\in\bigcap_n\overline{A_n}$.
Exhaust $I$ by increasing finite sets $J_n$. Projection to the
coordinates in $J_n$ is continuous, so the projection of $x$ is
in the closure of the projection of $A_n$. By the Fréchet–Urysohn
property there are $u_{n,k}\in A_n$ whose projections to $J_n$
tend to the projection of $x$ as $k\to\infty$.

Replace the coordinates of $u_{n,k}$ outside $J_n$ by those of $x$,
giving $v_{n,k}$. The modified rows converge to $x$. By the
[diagonal subsequence property](alpha-4-subsequence-diagonal.md),
there are strictly increasing $r(n)$ and indices $k(n)$ with
$v_{r(n),k(n)}\to x$. At each coordinate $i$, the modified and
original choices eventually agree, since $i\in J_{r(n)}$ for all
large $n$. Hence $u_{r(n),k(n)}\to x$ as well. These points belong
to $A_n$ since $r(n)\ge n$. $\blacksquare$
