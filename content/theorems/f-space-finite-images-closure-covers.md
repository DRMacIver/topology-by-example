---
name: Finite real images from covers by closures in small F-spaces
kind: general
concerns:
  properties: [f-space, cardinality-less-than-2-to-c]
status: lean
lean: TopologyByExample.FSpace.finite_image_of_closure_cover
---
## Statement

Let $X$ be an [F-space](../properties/f-space.md) of
[cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md).
Suppose $A\subseteq X$ is covered by the closures of finitely many
members of each nonempty open cover of $X$. Then $f[A]$ is finite
for every continuous $f:X\to\mathbb R$.

## Proof

Suppose $f[A]$ is infinite. We shall assign distinct points of $X$
to distinct ultrafilters on $\mathbb N$.

*Disjoint intervals.* Choose a strictly monotone sequence in $f[A]$.
Indeed, in any sequence of distinct values, the terms larger than all
later terms form a decreasing subsequence if there are infinitely many
of them. Otherwise each term in some tail has a larger term further
along, giving an increasing subsequence. Replacing $f$ by $-f$ if
necessary, write the increasing sequence as $(r_n)_{n\in\mathbb N}$. The disjoint open intervals
$I_n=(r_{2n},r_{2n+2})$ each meet $f[A]$ at $r_{2n+1}$.

For $B\subseteq\mathbb N$, put
$$U_B=f^{-1}\left[\bigcup_{n\in B} I_n\right].$$
Each union of intervals misses $r_0$. Distance to its complement is
continuous and positive exactly on the union, so $U_B$ is a cozero set.
Hence $\overline{U_B}$ and $\overline{U_{\mathbb N\setminus B}}$ are disjoint.

*Realising the ultrafilters.* Let $p$ be an
[ultrafilter on $\mathbb N$](../spaces/stone-cech-naturals/index.md).
There is a point $x_p$ in every $\overline{U_B}$ with $B\in p$.
Otherwise the complements of these closed sets cover $X$. Choose
finitely many of the complements whose closures cover $A$ and take
$n$ in the intersection of the corresponding members of $p$. The open
set $f^{-1}[I_n]$ meets $A$ and misses each chosen complement, so it
also misses each of their closures. This is a contradiction.

Distinct ultrafilters contain complementary subsets of $\mathbb N$,
so the disjointness of the corresponding closures makes their assigned
points distinct. There are
[$2^{\mathfrak c}$ ultrafilters on $\mathbb N$](../spaces/stone-cech-naturals/results/cardinality.md),
contrary to the cardinality bound on $X$. $\blacksquare$
