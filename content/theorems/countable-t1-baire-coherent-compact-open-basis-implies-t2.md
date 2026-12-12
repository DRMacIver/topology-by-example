---
name: Hausdorff separation in countable coherent Baire spaces with compact open bases
kind: implication
hypotheses: [countable, t1, baire, coherent, compact-open-basis]
conclusion: t2
status: lean
lean: TopologyByExample.CountableCoherentCore.t2Space_of_baire
---
## Statement

A [countable](../properties/countable.md) [$T_1$](../properties/t1.md)
[Baire](../properties/baire.md) space that is [coherent](../properties/coherent.md)
and has a [basis of compact open sets](../properties/compact-open-basis.md)
is [Hausdorff](../properties/t2.md).

## Proof

Suppose $x$ and $y$ are distinct points with no disjoint neighbourhoods.
Enumerate the space as $(z_n)_{n\geq 0}$, allowing repetitions. For each
$n$, one of $x,y$ differs from $z_n$. Choose a compact open neighbourhood
$K_n$ of that point missing $z_n$.

Every finite intersection of the $K_n$ meets the dense set of isolated
points. Indeed, the intersection is open and nonempty by the choice of
$x,y$, and the non-isolated points form a countable union of nowhere
dense singletons. Choose an isolated point $s_n$ in $K_0\cap\cdots\cap K_n$.

[Pass to a subsequence](countable-coherent-core-compact-d-space-implies-locally-compact.md)
which converges to each of its cluster points. Compactness of $K_0$ gives
one such limit $z_i$. The subsequence together with $z_i$ is compact.
By coherence its intersection with $K_i$ is compact too, since every
subset is saturated. But this intersection consists of isolated points
and contains a tail of the subsequence. That tail takes infinitely many
values because every point is eventually avoided. This contradicts
compactness. $\blacksquare$
