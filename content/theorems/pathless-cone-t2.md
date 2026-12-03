---
name: Uniform cones with lexicographic height preserve the Hausdorff property
kind: transfer
operator: pathless-cone
rule: all-implies
property: t2
lean: instance
status: lean
---
## Statement

The [uniform cone with lexicographic height](../operators/pathless-cone.md) over
a [Hausdorff](../properties/t2.md) space is Hausdorff.

## Proof

Let $C_K(X) = \{v\} \cup \bigl(X \times (K \setminus \{0_K\})\bigr)$ be the
uniform cone with lexicographic height over a Hausdorff space $X$, with height
function $h : C_K(X) \to K$.

Because $X$ and $K \setminus \{0_K\}$ are Hausdorff (as $K$ is linearly ordered),
their product $X \times (K \setminus \{0_K\})$ is Hausdorff; since this cylinder
is open in $C_K(X)$, any two distinct points in the cylinder have disjoint open
neighbourhoods in $C_K(X)$.

To separate the apex $v$ from a point $(x, t)$ with $t > 0_K$, use the density
of the order on $K$ to choose $a \in K$ with $0_K < a < t$. Then
$h^{-1}([0_K, a))$ and $h^{-1}((a, 1_K])$ are disjoint open neighbourhoods of
$v$ and $(x, t)$ in $C_K(X)$. $\blacksquare$
