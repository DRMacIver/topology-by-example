---
name: Regularity and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: regular
status: lean
lean: TopologyByExample.AlexandroffDuplicate.regularSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[regular](../properties/regular.md) if and only if $X$ is regular.

## Proof

Regularity passes to the inner subspace. If $X$ is regular and $B(U,F)$ is a basic
neighbourhood of $i(x)$, take a closed neighbourhood $K$ of $x$ inside $U$. Then
$p^{-1}(K)\setminus o[F]$ is a closed neighbourhood of $i(x)$ inside $B(U,F)$, since
outer singletons are clopen. Each outer singleton is itself a closed neighbourhood.
$\blacksquare$
