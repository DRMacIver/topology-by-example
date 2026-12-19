---
name: Cut points fixed by an abelian torsion group with finitely many orbits
kind: implication
hypotheses: [finitely-many-orbits, abelian-homeomorphism-group, torsion-homeomorphism-group, has-cut-point, ~has-isolated-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.OrbitCutPoint.hfpp
---
## Statement

Suppose $X$ has [a cut point](../properties/has-cut-point.md) and
[no isolated points](../properties/has-isolated-point.md). If its
homeomorphism group is [abelian](../properties/abelian-homeomorphism-group.md)
and [torsion](../properties/torsion-homeomorphism-group.md) with
[finitely many orbits](../properties/finitely-many-orbits.md), then $X$
has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Let $p$ be a cut point and suppose $gp\ne p$ for some homeomorphism
$g$. In a separation $X\setminus\{p\}=A\cup B$ we may assume $A$
misses the orbit of $p$, since
[no cut separates two members of its own orbit](cut-point-space-torsion-implies-not-finitely-many-orbits.md)
under the torsion hypothesis. For each $k$ moving $p$, the connected
set $k(A\cup\{p\})$ misses $p$ and contains $kp\in B$. Thus $kA$ misses
$A$.

Let $h$ fix $p$. The union $E$ of the translates $h^i A$ is a finite
union by torsion, so it is relatively clopen off $p$. Also $E$ misses
$gE$, since each $h^{-i}gh^j$ moves $p$. Act by $h$ on $E$ and by
the identity elsewhere. This gives a homeomorphism. Away from $p$ the
formula locally agrees with one of the two maps, since they agree at
$p$. At $p$ intersect a neighbourhood with its inverse image under $h$.
The inverse works the same way with $h^{-1}$.

This homeomorphism commutes with $g$ and fixes $gE$ pointwise, hence
fixes $E$ pointwise. Thus $h$ fixes $A$ pointwise. Consequently
$A\cup\{p\}$ meets each orbit at most once. It is finite and contains
a nonempty open set because $A$ is relatively open off $p$. Choose a
minimal nonempty open subset there. Its points are indistinguishable,
hence in a single orbit since transposing any two preserves every open
set. This gives an isolated point, a contradiction. $\blacksquare$
