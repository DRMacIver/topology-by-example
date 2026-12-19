---
name: Countable dispersion in separable homogeneous Lindelöf biconnected T₁ spaces under CH
kind: implication
hypotheses: [biconnected, homogeneous, lindelof, separable, t1]
conclusion: has-countable-dispersion-set
axioms: [ch]
status: lean
lean: TopologyByExample.HomogeneousDispersion.countable_dispersion
---
## Statement

Under the [continuum hypothesis](../axioms/ch.md), every
[separable](../properties/separable.md), [homogeneous](../properties/homogeneous.md),
[Lindelöf](../properties/lindelof.md), [biconnected](../properties/biconnected.md)
[$T_1$](../properties/t1.md) space has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Let $X$ be such a space and suppose no countable set disperses $X$. We construct two disjoint nondegenerate
connected sets, contradicting [biconnectedness](disjoint-connected-subsets-of-biconnected.md).

*Connected sets after countable deletions.* Fix a nonempty open set $U$ and a countable
set $D$. The sets $h^{-1}(U)$, as $h$ ranges over the homeomorphisms of $X$ onto itself,
cover $X$ by homogeneity. Choose a countable subcover and delete the union of the
corresponding sets $h^{-1}(D)$. This union is countable, so its complement contains a
nondegenerate connected set $C$. For some chosen $h$, the set $h(C)$ meets $U$, and
it misses $D$. In particular $U$ is uncountable, since otherwise we could take $D=U$.

For each open $U$ with $U$ and $X\setminus\overline U$ nonempty, consider
$$
F_U=\overline U\setminus\operatorname{int}\overline U.
$$
If $F_U$ were countable, the preceding argument would give nondegenerate connected
sets missing $F_U$ and meeting, respectively, the interior and the exterior of
$\overline U$. These disjoint open sets partition $X\setminus F_U$, so the two
connected sets would be disjoint. Hence $F_U$ is uncountable.

*Two dense connected sets.* Fix a countable dense set $Q$. Since
$\overline U=\overline{U\cap Q}$ for every open $U$, there are at most
$\mathfrak c$ different sets $F_U$. For each such boundary $F$ and each
$\alpha<\omega_1$, choose $x_{\alpha,F}\in F\setminus Q$, all distinct. Indeed,
by the continuum hypothesis we can enumerate the pairs in order type at most
$\omega_1$, so only countably many points are forbidden at each choice.

Put $A_\alpha=Q\cup\{x_{\alpha,F}:F\text{ is one of these boundaries}\}$.
The interiors of these sets are pairwise disjoint, since the intersection of
two distinct members lies in $Q$ and every nonempty open set is uncountable.
Only countably many interiors can be nonempty, since each of those contains
a different point of $Q$. Choose $A=A_\alpha$ with empty interior. Both $A$
and its complement are dense and meet every boundary in the family, the
complement containing all the points chosen for any $\beta\ne\alpha$.

Neither set is a singleton since singletons are closed and $X$ is uncountable.
If either set had a separation by open sets
$U,V$, density would give $U\cap V=\varnothing$. Then $V$ misses $\overline U$,
and $U\cup V$ misses $F_U$. This contradicts the construction. Thus $A$ and its complement
are connected, as required. $\blacksquare$
