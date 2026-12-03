---
name: Hereditary decomposability in inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.hereditarilyDecomposableSpace
---
## Statement

A *subcontinuum* is a nonempty compact connected subspace of a Hausdorff
space; it is *nondegenerate* if it has at least two points. A space is
*hereditarily decomposable* if every nondegenerate subcontinuum is the
union of two proper subcontinua.

Let $(X_n, f_n)$ be an inverse sequence of Hausdorff spaces with bonding maps
$f_n : X_{n+1} \to X_n$ (not required to be surjective). Suppose that every
$X_n$ is hereditarily decomposable and that the restriction of each $f_n$ to
any subcontinuum of $X_{n+1}$ has connected fibres. Then the inverse limit
$L$ is hereditarily decomposable.

## Proof

Let $C \subseteq L$ be an indecomposable subcontinuum (one that cannot be
written as the union of two proper subcontinua); we show that $C$ is a
singleton. Write $C_n = \pi_n(C) \subseteq X_n$, where $\pi_n : L \to X_n$ is
the $n$-th projection. Each $C_n$ is a subcontinuum of $X_n$, and because
$\pi_n = f_n \circ \pi_{n+1}$, the restrictions $f_n|_{C_{n+1}} : C_{n+1} \to C_n$
are continuous surjections with connected fibres.

The inverse limit of $(C_n, f_n|_{C_{n+1}})$ maps continuously and injectively
into $L$ by coordinate inclusion, and its image is $C$ because a
[compact subset of an inverse limit is determined by its coordinate images](compact-subsets-inverse-limit-projections.md);
since both spaces are compact Hausdorff, this coordinate inclusion is a
homeomorphism onto $C$. By the theorem that
[projections of a surjective compact monotone inverse sequence have connected fibres](monotone-inverse-limit-projection-fibers.md),
each projection $\pi_n|_C : C \to C_n$ is a continuous surjection with
connected fibres. Hence each $C_n$ is
[indecomposable](compact-monotone-images-indecomposable.md).

Because each $X_n$ is hereditarily decomposable, every $C_n$ is a singleton.
All coordinates are therefore constant on $C$, so $C$ itself is a singleton.
Consequently every nondegenerate subcontinuum of $L$ is decomposable.
$\blacksquare$
