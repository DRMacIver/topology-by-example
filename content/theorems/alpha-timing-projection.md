---
name: 'One matrix realising three identical row ideals and prescribed timing rules'
kind: general
concerns:
  properties: [alpha-4, countable, t2, almost-discrete, strongly-frechet-urysohn, frechet-urysohn]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Timing.Projection.represent
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $I$ and $(J_b)_{b\subseteq\mathbb N}$ be proper ideals containing
the finite sets, with $I\not\le_K J_b$ in the
[Katětov order](alpha-timing-katetov.md) for every $b$.

There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space $X$ with
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
[countable power](../operators/countable-power.md).
Every point of $X$ satisfies all the
[static choice principles](alpha-timing-katetov.md) $S_{J_b^+}$.

At its nonisolated point one disjoint array of converging rows has
exactly $I$ as each of its three row ideals. These consist of the
sets of indices on which a single converging set keeps almost all,
infinitely many or at least one point of each indicated row,
respectively.

## Proof

Use $D=\mathbb N\times\mathbb N$ with projection $\pi$ onto the
first coordinate, and bounding ideal
$$
 \mathcal B=\{A\subseteq D:\pi[A]\in I\}.
$$
It contains all standard fibres $R_i=\{i\}\times\mathbb N$.
No member of $\mathcal B$ meets every fibre.

For any array $s_n$ of infinite sets and any fixed $b$, take
distinct $u_n\in s_n$. The map $n\mapsto\pi(u_n)$ cannot witness
$I\le_K J_b$, so some $H\notin J_b$ has
$\{\pi(u_n):n\in H\}\in I$. The set of replies on $H$ is infinite
and belongs to $\mathcal B$. Thus this ideal meets the matrix
requirements for [$\alpha_4$](../properties/alpha-4.md) with the
fibres excluding [$\alpha_2$](../properties/alpha-2.md).

To handle all the $J_b$ together, let the first row $s_0$ specify
$b=\{k:(0,2k)\in s_0\}$. Require nonempty hits on a $J_b$-positive
set of the remaining rows $s_{n+1}$, indexed by $n$.
The preceding argument still works after deleting finitely many
points in each row, with $b$ read from the original first row.
The [matrix selection theorem](alpha-timing-matrix.md) gives this
extra condition in a single model. To apply it for a particular $b$,
prepend the row consisting of the odd positions in $R_0$ and
the points $(0,2k)$ for $k\in b$. This is an infinite converging
row. The [hit ideal test](alpha-timing-katetov.md) gives the
required static rules at the corner. At isolated points every offer contains the point itself.

Every converging set has projection in $I$, so the hit ideal on
the standard fibres is contained in $I$. Conversely, for $H\in I$,
the union of the fibres over $H$ belongs to $\mathcal B$. The
cofinite conclusion of the same theorem gives cofinite capture
on $H$. The three row ideals are nested, so each equals $I$.

The [properties of the matrix model](alpha-timing-matrix.md)
give the required topological conclusions. $\blacksquare$

In particular $X$ has [$\alpha_4$](../properties/alpha-4.md).
Each $J_b$ contains the finite sets, so a successful set of
reply times is infinite. Apply the [endpoint rule](alpha-timing-katetov.md).
$\blacksquare$
