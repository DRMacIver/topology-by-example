---
name: Uniformly small paths in compact locally path connected spaces
kind: general
status: lean
lean: TopologyByExample.Peano.exists_uniform_small_path_family
---
## Statement

Let $X$ be a nonempty compact path-connected locally path-connected metric space.
One can choose, for each $x,y\in X$, a path $p_{x,y}$ from $x$ to $y$ so
that for every $\varepsilon>0$ there is a $\delta>0$ satisfying
$$d(x,y)<\delta\quad\Longrightarrow\quad
  d(p_{x,y}(t),x)<\varepsilon\quad(0\le t\le1).$$

## Proof

First fix $\varepsilon>0$. Cover $X$ by path-connected open sets, each
contained in a ball of radius $\varepsilon/2$. A Lebesgue number for this
cover gives $\delta>0$ such that any two points less than $\delta$ apart
lie in one of these sets. A path within that set stays less than
$\varepsilon$ from its initial point, by the triangle inequality.

For each $n\ge0$, choose a positive radius $d_n$ for the bound
$1/(n+1)$. Choose a decreasing positive sequence $s_n$ with
$s_n\le d_n$ and $s_n\le1/(n+1)$, by taking successive minima.
If $x=y$, choose the constant path. Otherwise let $k$ be the least
index with $s_k\le d(x,y)$; such an index exists because $s_k\to0$.
For $k=0$ choose any path. For $k>0$, the preceding scale supplies a
path staying within $1/k$ of $x$.

Given $\varepsilon>0$, choose $n$ with $1/(n+1)<\varepsilon$ and put
$\delta=s_{n+1}$. If $d(x,y)<\delta$, the first failed scale satisfies
$k>n+1$, so the selected path has the required bound. $\blacksquare$
