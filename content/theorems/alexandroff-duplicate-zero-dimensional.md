---
name: Zero-dimensionality and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: zero-dimensional
status: lean
lean: TopologyByExample.AlexandroffDuplicate.zeroDimensionalSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[zero-dimensional](../properties/zero-dimensional.md) if and only if $X$ is
zero-dimensional.

## Proof

*If $X$ is zero-dimensional.* Every outer singleton $\{o(x)\}$ is clopen in $D(X)$. Given
an open neighbourhood $W$ of an inner point $i(x)$, choose an open neighbourhood $U$ of
$x$ in $X$ and a finite set $F \subseteq X$ with $B(U, F) \subseteq W$. By
zero-dimensionality of $X$, pick a clopen neighbourhood $V \subseteq U$ of $x$. Then
$p^{-1}(V)$ is clopen in $D(X)$ and $o[F]$ is a finite union of clopen singletons, so
$B(V, F) = p^{-1}(V) \setminus o[F]$ is a clopen neighbourhood of $i(x)$ contained in $W$.

*If $D(X)$ is zero-dimensional.* Given an open neighbourhood $U$ of $x$ in $X$, the
preimage $p^{-1}(U)$ is an open neighbourhood of $i(x)$ in $D(X)$, so it contains a clopen
neighbourhood $W$ of $i(x)$. Then $i^{-1}(W) \subseteq U$ is a clopen neighbourhood of $x$
in $X$. $\blacksquare$
