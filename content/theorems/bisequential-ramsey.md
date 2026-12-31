---
name: A countable ultrafilter test for the Ramsey property
kind: general
concerns:
  properties: [alpha-3]
status: lean
lean: TopologyByExample.Alpha.ramsey_of_ultrafilters
---
## Statement

Suppose that whenever an ultrafilter $\mathcal U$ containing a
countable set converges to $x$, there are decreasing sets
$B_n\in\mathcal U$ such that each neighbourhood of $x$ contains
some $B_n$.

Then the space has the **Ramsey property**. Given $s_{ij}\to y_i$
as $j\to\infty$ for each $i$ and $y_i\to x$, there is an infinite
$M\subseteq\mathbb N$ such that for each neighbourhood $V$ of $x$
there exists $k$ with $s_{ij}\in V$ whenever $i,j\in M$ and
$k<i<j$.

## Proof

Fix a free ultrafilter $\mathcal F$ on $\mathbb N$. Put
$$
 A\in\mathcal U \quad\Longleftrightarrow\quad
 \{i:\{j:s_{ij}\in A\}\in\mathcal F\}\in\mathcal F.
$$
The ultrafilter laws follow by applying the laws for $\mathcal F$
twice. The countable range of the array belongs to $\mathcal U$.
An open neighbourhood of $x$ contains $y_i$ for all large $i$,
and for each such $i$ it contains $s_{ij}$ for all large $j$.
Thus $\mathcal U$ converges to $x$.

Take the sets $B_n$ from the hypothesis. Choose $i_0<i_1<\cdots$
so that $J_n=\{j:s_{i_n j}\in B_n\}$ belongs to $\mathcal F$
and $i_n\in J_m$ for every $m<n$. At step $n$ the first condition
holds on a member of $\mathcal F$ by the definition of $\mathcal U$.
Intersect this with the finitely many earlier $J_m$ and a cofinite
tail to make the choice.

Set $M=\{i_n:n\in\mathbb N\}$. If $V$ contains $B_n$, then
$s_{i_a i_b}\in B_a\subseteq V$ for $n\le a<b$. $\blacksquare$

The hypothesis holds in every
[bisequential space](bisequential-frechet-urysohn.md), where the
condition applies to every convergent ultrafilter.
The Ramsey property [implies $\alpha_3$](ramsey-implies-alpha-3.md),
which also follows from the hypothesis by a
[direct argument](alpha-3-countable-ultrafilter-test.md).
