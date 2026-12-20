---
name: Strong local homogeneity and compact-open inversion force completeness in metrizable groups
kind: implication
hypotheses: [metrizable, admits-topological-group-structure, strongly-locally-homogeneous, compact-open-homeo-group]
conclusion: completely-metrizable
status: lean
lean: TopologyByExample.HomeoGroups.completelyMetrizable_of_group_slh_compactOpen
---
## Statement

Suppose a [metrizable](../properties/metrizable.md) space $X$
[admits a topological group structure](../properties/admits-topological-group-structure.md)
and is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
If its [homeomorphism group is topological in the compact-open topology](../properties/compact-open-homeo-group.md),
then $X$ is [completely metrizable](../properties/completely-metrizable.md).

## Proof

Fix a compatible group law on $X$. As translations act transitively, if
one point has a compact neighbourhood then the space is locally compact,
which [suffices](metrizable-weakly-locally-compact-implies-completely-metrizable.md).
Suppose no point has one. If all components were singletons, then
[connectedness of the quasicomponents](strongly-locally-homogeneous-implies-connected-quasicomponents.md)
would give [total separation](totally-disconnected-connected-quasicomponents-implies-totally-separated.md),
hence [local compactness](totally-separated-homogeneous-compact-open-homeo-group-implies-locally-compact.md).
So the components are [open](homogeneous-slh-nontrivial-component-implies-open-components.md)
and $X$ is [locally connected](regular-strongly-locally-homogeneous-open-components-implies-locally-connected.md).

**A compact separator.** Take distinct points $x,y$ in one component $C$
and disjoint open neighbourhoods $U,W$ of them inside $C$. Continuity of
inversion at the identity gives finitely many compact-open conditions
$h[K_i]\subseteq U_i$, with $K_i\subseteq U_i$, which together imply
$h^{-1}(x)\in U$. Put $K=\bigcup_i K_i$. Take an open neighbourhood
$V$ of $x$ in $C$, contained in every $U_i$ for which $x\in K_i$
and missing all the other $K_i$.

Choose a homeomorphism $g$ fixing the complement of $V$ with
$z=g^{-1}(x)\notin K$. Indeed strong local homogeneity gives a neighbourhood
within which we may choose $z$, and $K$ contains no neighbourhood of $x$.
For any homeomorphism $f$ fixing $K$ pointwise, $g\circ f^{-1}$ satisfies
all the conditions, so $f(z)\in U$. Thus the orbit $A$ of $z$ under the
pointwise stabilizer of $K$ lies in $U$. Every orbit in $X\setminus K$
is open by strong local homogeneity, so $A$ and the union $B$ of the
other such orbits are both open. Both meet $C$, since $W$ cannot be
contained in $K$.

**Completeness.** Consider a Cauchy ultrafilter $\mathcal F$ for the left
uniformity on $X$. Choose $p\in C\cap A$ and $q\in C\cap B$.
By the Cauchy property we can choose $a$ so that
$$
a^{-1}tp\in A,\qquad a^{-1}tq\in B
$$
for $\mathcal F$-almost all $t$. Indeed take $a$ in a member of
$\mathcal F$ whose pairwise left differences lie sufficiently close
to the identity.

Suppose $\mathcal F$ has no limit. For each $u\in X$ the compact set
$aKu^{-1}$ has an open neighbourhood whose complement belongs to
$\mathcal F$. This follows by taking a finite cover by open sets
outside the ultrafilter. By compactness and continuity, the neighbourhood
contains $aKV^{-1}$ for some connected open neighbourhood $V$ of $u$.
Thus $a^{-1}tV$ misses $K$ for $\mathcal F$-almost all $t$.
By connectedness it then lies entirely in $A$ or entirely in $B$.

Consequently the side containing $a^{-1}tu$ for $\mathcal F$-almost
all $t$ is well defined by the ultrafilter property and is locally
constant in $u$. This contradicts the different sides at $p$ and $q$.
Every Cauchy ultrafilter therefore converges. The left uniformity
is complete, and first countability makes it metrizable. $\blacksquare$
