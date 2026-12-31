---
name: 'A product has $\alpha_1$ exactly when its factors do and fewer than $\mathfrak b$ of them are not indiscrete'
kind: general
concerns:
  properties: [alpha-1, alpha-4, indiscrete]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.one_pi_bounds
---
## Statement

Let $X=\prod_{i\in I}X_i$ be nonempty and let $J$ be the set of
indices where $X_i$ is not [indiscrete](../properties/indiscrete.md).
Then $X$ has [$\alpha_1$](../properties/alpha-1.md) if and only if
every $X_i$ has $\alpha_1$ and $|J|$ is less than the
[bounding number](../axioms/bounding-number-aleph-one.md) $\mathfrak b$.
If $X$ has just [$\alpha_4$](../properties/alpha-4.md), then still
$|J|<\mathfrak b$.

## Proof

*Combining the coordinates.* Let $S_n$ be countably infinite sets
converging to $x$ in $X$. For each $i\in J$, use the
[one-coordinate argument for binary products](product-alpha-1.md).
It gives a subset $B_i$ of $\bigcup_n S_n$ containing almost all of
every $S_n$ such that for each neighbourhood $U$ of $x_i$ only
finitely many points of $B_i$ have $i$-th coordinate outside $U$.

Assign distinct natural number codes to the points of $\bigcup_n S_n$.
Let $f_i(n)$ bound the codes in $S_n\setminus B_i$. Since
$|J|<\mathfrak b$, one function $g$ eventually dominates each $f_i$.
Keep from $S_n$ those points with codes greater than $g(n)$. Their
union $A$ almost contains each $S_n$. It lies almost entirely in each
$B_i$, since for that $i$ only finitely many rows contribute exceptions,
each contributing finitely many.

Thus $A$ has only finitely many exceptions to every neighbourhood
condition on one coordinate. Indiscrete factors impose no conditions.
A basic neighbourhood imposes only finitely many conditions, so $A$
converges to $x$.

*Necessity.* Each factor embeds into the nonempty product, and
[$\alpha_1$ is hereditary](alpha-properties-hereditary.md).
Suppose $|J|\ge\mathfrak b$ and choose an unbounded family
$(f_i)_{i\in J}$ in $\mathbb N^{\mathbb N}$, allowing repetitions.
For $i\in J$ choose points $a_i,b_i$ and a neighbourhood $V_i$ of
$b_i$ missing $a_i$. Fix an arbitrary $b_i$ elsewhere.

Define $p_{nk}$ by starting at $b$ and changing coordinate $i\in J$
to $a_i$ whenever $k\le f_i(m)$ for some $m\le n$. For each fixed
$n$ every coordinate is eventually $b_i$, so $p_{nk}\to b$ as
$k\to\infty$.

If the product had $\alpha_4$, the
[diagonal subsequence property](alpha-4-subsequence-diagonal.md)
would give $p_{n_j k_j}\to b$ with strictly increasing $n_j$.
For each $i\in J$ these terms eventually have $i$-th coordinate
in $V_i$. Hence $k_j>f_i(j)$ eventually, since $j\le n_j$.
This contradicts unboundedness. $\blacksquare$
