---
name: 'Testing $\alpha$-implications on sober symmetrizable spaces'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, symmetrizable, t1, frechet-urysohn, sigma-compact, countable-network, sober, dense-isolated-points, has-countable-dispersion-set, coherent]
status: lean
lean: TopologyByExample.Alpha.symmetrizable_test_iff
---
## Statement

An implication between any two of
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md) holds for all spaces
if and only if it holds for all spaces with the following properties.

- They are [symmetrizable](../properties/symmetrizable.md),
  [$T_1$](../properties/t1.md) and
  [Fréchet–Urysohn](../properties/frechet-urysohn.md).
- They are [$\sigma$-compact](../properties/sigma-compact.md)
  with a [countable network](../properties/countable-network.md).
- They are [sober](../properties/sober.md) and fail
  [coherence](../properties/coherent.md).
- They have [dense isolated points](../properties/dense-isolated-points.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

*From all spaces to the indicated class.* Restrict the implication to this class.

*From the indicated class to all spaces.* Suppose the implication fails.
By the [countable test](alpha-countable-frechet-test.md) it fails on
a countable space $X$. Choose a point $x$ witnessing failure of the
conclusion. One of the input sets is an infinite $A\in\mathcal I_x$.
The [line of common limits $L_x$](alpha-line-of-limits.md) still has
the premise and fails the conclusion. We check its other properties.

*Symmetric balls.* Choose an injection $i:X\to\mathbb N$. Label
each real $r$ by some $A_r\in\mathcal I_x$ so that every label occurs
densely. Indeed, there are at most continuum many pairs consisting
of a label and a rational open interval. Well-order these pairs in
order type their cardinality. For each pair pick a new real in its
interval, possible since fewer than continuum many have been used,
and assign that label. Label any remaining points by the empty set.

At level $n$, take the ordinary balls of radius $1/(n+1)$ on the line
and singletons on $X$. Add symmetric pairs $(r,b)$ with $b\in A_r$
and $i(b)\ge n$. The balls decrease to their centres. An open set
contains a ball at every point. At $b\in X$ take $n>i(b)$, and at
$r$ take $n$ large enough for the ordinary ball and to exclude the
finitely many missing points of $A_r$. Conversely, a set containing
a ball at each point has open real trace. If nonempty this trace meets
every label, so the set contains almost all points of every label.
This proves symmetrizability and [hence $T_1$](symmetrizable-implies-t1.md).

*Sequences.* Let $r$ lie in the closure of $S\subseteq L_x$.
If $r$ lies in the ordinary closure of $S\cap\mathbb R$, take a
sequence there. Otherwise some $B\in\mathcal I_x$ meets $S\cap X$
infinitely. Indeed, if every intersection were finite, the complement
of $S\cap X$ in $X$ together with an open interval at $r$ avoiding $S$
would be an open neighbourhood missing $S$. A sequence of distinct
points from $B\cap S$ converges to $r$. The points outside the line
are isolated.

*Size and dispersion.* The singletons of $X$ and the rational open
intervals of the line form a countable network. Replacing the
intervals by compact intervals $[-n,n]$ gives a countable compact
cover. Removing $X$ and the rational points leaves the irrationals
with their usual topology. Any two distinct points there are separated
by a rational cut.

*Sobriety and coherence.* Every nonempty open set meets the isolated
copy of $X$, since any open set meeting the line contains almost all
of $A$. An irreducible set containing an isolated point can contain
no other point, since the singleton and its complement are open.
The remaining irreducible sets lie in the Hausdorff line and are
also singletons. This gives sobriety. For distinct reals $r,s$ the
sets $A\cup\{r\}$ and $A\cup\{s\}$ are compact and, by $T_1$,
saturated. Their intersection is infinite discrete and hence
noncompact. $\blacksquare$
