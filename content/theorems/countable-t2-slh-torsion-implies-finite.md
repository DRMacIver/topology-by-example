---
name: Countable Hausdorff strongly locally homogeneous spaces with a torsion homeomorphism group are finite
kind: implication
hypotheses: [countable, t2, strongly-locally-homogeneous, torsion-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_countable_slh_torsion
lean_proof: TopologyByExample.HomeoGroups.finite_of_countable_slh_torsion X
---
## Statement

Every [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Suppose $p$ is nonisolated. Strong local homogeneity gives an open
neighbourhood $W_0$ of $p$ on which every point is the image of $p$
under a homeomorphism. Thus $W_0$ has no isolated points.

Enumerate the space as $(x_n)_{n\ge0}$. Inside each nonempty open $W_n$
choose two distinct points $a,b$ with $a\ne x_n$. Separate $a$ from
$b$ and from $x_n$ by disjoint neighbourhoods in each case. This gives
disjoint open sets $W_{n+1},U_n$ inside $W_n$, containing $a,b$
respectively, with $W_{n+1}$ also disjoint from a neighbourhood of
$x_n$. The sets $U_n$ are pairwise disjoint and locally finite, since
this neighbourhood of $x_n$ misses all $U_j$ with $j>n$.

Choose $q_n\in U_n$. As in the
[first-countable case](first-countable-t2-slh-torsion-implies-finite.md),
there is a homeomorphism $f_n$ fixing the complement of $U_n$ with
$f_n^i(q_n)\ne q_n$ for $1\le i\le n$. Indeed, start with the identity.
At a first return to $q_n$, postcompose with a homeomorphism moving
$q_n$ and fixing everything outside a neighbourhood in $U_n$ missing
the earlier positive iterates. This postpones the first return, and
finitely many such steps suffice.

Apply $f_n$ on $U_n$ and fix all other points. Every $f_n$ preserves
$U_n$, so the inverse acts by $f_n^{-1}$ on the same pieces. Both
maps are continuous since each agrees locally with a finite composition
of homeomorphisms. The resulting homeomorphism has infinite order,
as its $n$th power moves $q_n$ for each $n>0$. This contradiction
shows that the space is discrete, hence
[finite](discrete-torsion-homeo-implies-finite.md). $\blacksquare$
