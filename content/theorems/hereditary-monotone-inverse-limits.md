---
name: Hereditary decomposability in inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.hereditarilyDecomposableSpace
---
## Statement

A *subcontinuum* is a nonempty compact connected subspace of a Hausdorff
space. It is *nondegenerate* if it has at least two points. A space is
*hereditarily decomposable* if every nondegenerate subcontinuum is the
union of two proper subcontinua.

Let $(X_n,f_n)$ be an inverse sequence of Hausdorff spaces. Suppose that
every $X_n$ is hereditarily decomposable and that the restriction of
$f_n$ to each subcontinuum of $X_{n+1}$ has connected fibres.
Then the inverse limit is hereditarily decomposable. The bonding maps
need not be onto.

## Proof

Let $C$ be an indecomposable subcontinuum of the inverse limit $L$, and
write $C_n=\pi_n(C)$. The restrictions $C_{n+1}\to C_n$ are onto and
have connected fibres. Their inverse limit maps into $L$ by coordinate
inclusion. Its image is exactly $C$, because a
[compact subset of an inverse limit is determined by its coordinate images](compact-subsets-inverse-limit-projections.md).
The [projections of an onto compact monotone inverse sequence have connected fibres](monotone-inverse-limit-projection-fibers.md).
Their fibre images under coordinate inclusion are exactly the fibres of
$\pi_n|C$, so these are connected as well. Thus each map $C\to C_n$ is
a compact monotone surjection, and $C_n$ is
[indecomposable](compact-monotone-images-indecomposable.md).
Hereditary decomposability of $X_n$ makes $C_n$ a singleton.
All coordinates are therefore constant on $C$, so $C$ is a singleton.
Consequently every nondegenerate subcontinuum of $L$ is decomposable.
$\blacksquare$
