---
name: Countable dispersion in separable countable dense homogeneous biconnected T₁ spaces under CH
kind: implication
hypotheses: [biconnected, countable-dense-homogeneous, separable, t1]
conclusion: has-countable-dispersion-set
axioms: [ch]
status: lean
lean: TopologyByExample.CountableDenseHomogeneousSpace.countable_dispersion_ch
---
## Statement

Under the [continuum hypothesis](../axioms/ch.md), every
[separable](../properties/separable.md),
[countable dense homogeneous](../properties/countable-dense-homogeneous.md),
[biconnected](../properties/biconnected.md) [$T_1$](../properties/t1.md) space
has a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Suppose $X$ has no countable dispersion set. Fix a countable dense set $E$.
Then $X\setminus E$ contains a connected set $C$ with at least two points.
Choose $y\in C$.

*Connected sets through prescribed points.* Let $D$ be countable and $x\notin D$.
The [homeomorphism orbits are open](separable-cdh-implies-open-orbits.md), so
connectedness gives [homogeneity](open-orbits-connected-implies-homogeneous.md).
Take a homeomorphism $f$ of $X$ carrying $x$ to $y$. Since $f(D)$ misses $y$,
there is a [homeomorphism $g$ fixing $y$](cdh-finite-stabiliser-countable-sets.md)
and taking $f(D)$ into $E$. Thus $(g\circ f)^{-1}(C)$ is a nondegenerate
connected subset of $X\setminus D$ containing $x$.

*Survival in every open set.* If a nonempty open set $U$ were countable,
take $x\in U$ and $D=U\setminus\{x\}$. The connected set just obtained would
have an isolated point $x$, impossible in a nondegenerate connected $T_1$
space. Hence given any countable $D$ and nonempty open $U$, we can choose
$x\in U\setminus D$ and obtain a nondegenerate connected set meeting $U$
and missing $D$.

This is precisely the property obtained from homogeneity and the Lindelöf
condition in the [proof for homogeneous Lindelöf spaces](ch-biconnected-homogeneous-dispersion.md).
The rest of that argument applies without change. The boundaries of closures
of nonempty open sets that are not dense are uncountable, and under the
continuum hypothesis one can partition $X$ into two dense sets meeting all
those boundaries. Both are nondegenerate and connected, contradicting
biconnectedness. $\blacksquare$
