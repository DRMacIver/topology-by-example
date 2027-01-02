---
name: 'Coding $\alpha_4$ in arbitrary products by questions and common answers'
kind: general
concerns:
  properties: [alpha-4, indiscrete]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Arity.Uniform.representable_of_products
---
## Statement

Let $(X_v)_{v\in V}$ be any family of nonempty spaces with
[$\alpha_4$](../properties/alpha-4.md), none
[indiscrete](../properties/indiscrete.md), with $|X_v|\le\mathfrak c$
for each $v\in V$. Suppose $Q$ is a condition on maps $f:J\to V$
from arbitrary sets which holds exactly when
$\prod_{j\in J}X_{f(j)}$ has $\alpha_4$.

Put $B=\mathcal P(\mathbb N)$. There are relations
$R_v\subseteq B\times B$, each *total* in the sense that
$\forall b\in B\ \exists t\in B\ R_v(b,t)$, such that $Q$ holds
on $f:J\to V$ if and only if $|J|<\mathfrak c$ and
$$
 \forall b:J\to B\quad\exists t\in B\quad
 \forall j\in J\quad R_{f(j)}(b(j),t).
$$

## Proof

*Questions and answers.* In each $X_v$ a question consists of
$x\in X_v$ and an array $s:\mathbb N^2\to X_v$ with
$s(n,m)\to x$ as $m\to\infty$ for every $n$. Use $B$ to index all
these questions, allowing repetitions. There is a constant array
since $X_v$ is nonempty, and there are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ possibilities. Independently
of $v$, use $B$ to index all pairs of maps
$r,c:\mathbb N\to\mathbb N$ with $r$ strictly increasing.
Say $R_v(b,t)$ holds if the pair indexed by $t$ answers the question
indexed by $b$ in $X_v$, meaning
$$
 s(r(k),c(k))\longrightarrow x.
$$
Each relation is total by the
[diagonal subsequence theorem](alpha-4-subsequence-diagonal.md).

*From common answers to $\alpha_4$.* Consider countably infinite
sets $A_n$ in the product converging to a common point $x$.
Enumerate each $A_n$ bijectively as the $n$th row of an array $s$.
Every row converges to $x$, so at each coordinate it gives a question
in the corresponding space. A common answer gives a diagonal through
strictly increasing rows converging at each coordinate and hence in
the product. The union of its range with $A_0$ is countably infinite,
meets infinitely many $A_n$ and has just finitely many points outside
each neighbourhood of $x$. This proves $\alpha_4$ in the product.

*From $\alpha_4$ to common answers.* Given questions at every
coordinate, take the corresponding arrays and limits as the
coordinates of a single array and limit in the product. Convergence
in each row holds coordinatewise. The diagonal subsequence theorem
in the product gives a pair of maps providing a common answer.
The [product bound](alpha-1-product-bound.md) gives
$|J|<\mathfrak b\le\mathfrak c$ since all factors are nonempty and
none is indiscrete, using the [bounds for $\mathfrak b$](bounding-number-bounds.md).
$\blacksquare$
