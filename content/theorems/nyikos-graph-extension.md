---
name: Giving a sequence a limit by closing a graph
kind: general
status: lean
lean: TopologyByExample.Nyikos.Local.exists_graph_extension
concerns:
  properties: [first-countable, locally-compact, t2]
  operators: [one-point-compactification]
---
## Statement

Let $Y$ be a [locally compact](../properties/locally-compact.md)
[first countable](../properties/first-countable.md) Hausdorff space of
[weight](nyikos-weight.md) less than the
[bounding number](../axioms/bounding-number-aleph-one.md) $\mathfrak b$.
Let $(y_n)$ be a sequence with no [cluster point](../properties/countably-compact.md)
in $Y$. Then $Y$ embeds densely in a locally compact first countable
Hausdorff space $Z$ in which $(y_n)$ converges. There is a single
countable family of subsets of $Z$ such that each neighbourhood of each
point of $Z\setminus Y$ contains a neighbourhood of that point from the
family.

## Proof

*Choosing compact neighbourhoods.* Every compact set contains only
finitely many terms of the sequence, counting indices. Indeed, cover it
by open sets each containing only finitely many terms and pass to a
finite subcover. Choose a base $\mathcal B$ of size less than
$\mathfrak b$ consisting of open sets with compact closures. To obtain
one, discard from a small base the members without compact closure.
There are still basic sets inside arbitrarily small compact
neighbourhoods, which are closed by Hausdorffness.

For each $n$ take a decreasing base $(K_{n,j})_{j\in\mathbb N}$ of
compact neighbourhoods at $y_n$. Refine each member of a countable
neighbourhood base to a compact neighbourhood, then take successive
finite intersections. These remain compact by Hausdorffness.
For $B\in\mathcal B$ choose $f_B(n)$
so that $K_{n,f_B(n)}$ misses $\overline B$ whenever $y_n\notin\overline B$.
Use $0$ for the remaining indices. A single function $f$ eventually
dominates all $f_B$. Thus $K_n=K_{n,f(n)}$ form a *locally finite*
family, meaning that each point has a neighbourhood meeting only
finitely many of them. Indeed each $B$ misses all sufficiently late $K_n$.

*Choosing a function.* The space $Y$ is [regular](t2-weakly-locally-compact-implies-regular.md)
and hence [completely regular](regular-weakly-locally-compact-implies-completely-regular.md).
Choose a continuous $g_n:Y\to[0,1]$ equal to $1$ at $y_n$ and to $0$
off the interior of $K_n$. Put
$$
g(y)=\min\left(1,\sum_{n\in\mathbb N}g_n(y)\right).
$$
The sum is locally finite, so $g$ is continuous. It equals $1$ at
every $y_n$ and vanishes outside $\bigcup_n K_n$.

*The extension.* Let $Y^*=Y\cup\{\infty\}$ be the
[one-point compactification](../operators/one-point-compactification.md).
It is compact Hausdorff, since a compact neighbourhood of a point of
$Y$ separates it from $\infty$ and an open set about $\infty$ leaves a
compact set to cover. In $Y^*\times[0,1]$ take
$$
Z=\overline{\{(y,g(y)):y\in Y\}}\setminus\{(\infty,0)\}.
$$
This is an open subspace of a compact Hausdorff space, hence locally
compact by [normality of compact Hausdorff spaces](compact-t2-implies-normal.md).
The graph of $g$ is a dense copy of $Y$ and is open in $Z$, since
it is closed in $Y\times[0,1]$. Its points therefore have countable
neighbourhood bases. The graph points over $y_n$ tend to $(\infty,1)$
because $(y_n)$ eventually leaves each compact set. This limit belongs
to $Z$.

*The countable family at the new points.* Each new point is
$(\infty,t)$ with $t>0$. Use intersections with $Z$ of the sets
$$
\left(Y^*\setminus\bigcup_{n\in F}K_n\right)\times J,
$$
where $F\subseteq\mathbb N$ is finite and $J$ runs through a countable
base of relatively open intervals for $(0,1]$. Given a
neighbourhood at $(\infty,t)$, first fit inside it the intersection
with $Z$ of $(Y^*\setminus K)\times J$, with $K$ compact and
$t\in J$. By local finiteness and compactness only finitely many $K_n$
meet $K$. Take these indices for $F$. A graph point with second coordinate
in $J$ has first coordinate in some $K_n$, so the indicated set with
this $F$ also misses every point over $K$. This proves the required
refinement and first countability. $\blacksquare$
