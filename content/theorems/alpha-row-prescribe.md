---
name: 'Prescribing successes and failures of cofinite capture up to the bounding number'
kind: general
concerns:
  properties: [alpha-1, countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.prescribe_iff
---
## Statement

Let $\mathcal I,\mathcal N$ each contain at most
[$\mathfrak b$](bounding-dominating-splitting-numbers.md)
subsets of $\mathbb N$. The following are equivalent.

1. Some [converging array](alpha-triple-tails.md) has cofinite row
   ideal $B$ containing every member of $\mathcal I$ and no member
   of $\mathcal N$.
2. $\mathcal N$ misses the [hull](alpha-hitting-hull.md) of $\mathcal I$.

One can require the array to have disjoint rows, both later ideals
full, and its limit to be the unique nonisolated point of a
countable Hausdorff [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space.

## Proof

*Necessity.* The first ideal is [closed below $\mathfrak b$](alpha-row-closure.md)
even with overlapping rows. It therefore contains the hull.

*Sufficiency.* Assign distinct ordinals below $\mathfrak b$ to
the positive requests $E\in\mathcal I$. Separately assign distinct
ordinals below $\mathfrak b$ to the pairs $(D,\xi)$ with
$D\in\mathcal N$ and $\xi<\mathfrak b$. Fix an unbounded family
$(u_\xi)_{\xi<\mathfrak b}$ of increasing functions on $\mathbb N$.

For each pair take the family $\mathcal G$ of positive requests
indexed strictly earlier than the pair. Since $D$ lies outside
$\mathcal G^{\perp\perp}$, some infinite $Z\subseteq D$ meets each
member of $\mathcal G$ finitely. Define
$$
 f_{D,\xi}(n)=
 \begin{cases}
 u_\xi(\min(Z\setminus[0,n]))&n\in Z,\\
 0&n\notin Z.
 \end{cases}
$$
Take the [ideal of bounded restrictions](alpha-row-restrictions.md)
of these functions. For any $E\in\mathcal I$ the functions indexed
up to and including its ordinal have a common eventual bound by
cardinality. Each later function is eventually zero on $E$.

Suppose $g$ eventually bounded every function on $D\in\mathcal N$.
Fix $\xi$ and its corresponding $Z$. For large $n$ the last
$j\in Z$ at or before $n$ is past all exceptions for $f_{D,\xi}$.
Hence
$$
 u_\xi(n)\le f_{D,\xi}(j)\le g(j)\le\max_{i\le n}g(i).
$$
The same final bound works eventually for every $\xi$, a
contradiction. Finally [shrink the first ideal](alpha-triple-adjustment.md)
of the all-full triple to this bounded restriction ideal. $\blacksquare$
