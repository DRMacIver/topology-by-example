---
name: Clopen separation in small $k$-Rothberger F-spaces
kind: implication
hypotheses: [f-space, cardinality-less-than-2-to-c, k-rothberger]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.FSpace.stronglyZeroDimensional_of_kRothberger
---
## Statement

Every [$k$-Rothberger](../properties/k-rothberger.md)
[F-space](../properties/f-space.md) of
[cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md)
is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Let $f:X\to\mathbb R$ be continuous. It sends
[compact sets to finite sets](f-space-finite-images-compact.md).
Applying the [selection rule for images](compact-to-finite-cover-games.md)
to $f:X\to f[X]$ shows that $f[X]$ is
[$\omega$-Rothberger](../properties/omega-rothberger.md), hence
[Rothberger](omega-rothberger-implies-rothberger.md).

As in the [interval argument for Rothberger spaces](rothberger-implies-strongly-zero-dimensional.md),
cover $f[X]$ at turn $n\ge 0$ by intervals of radius $2^{-n}$ and
select one interval per turn to cover $f[X]$. Their lengths sum to $4$,
so $f[X]$ misses some point of $[0,5]$. Thus
[disjoint zero sets have clopen separators](strongly-zero-dimensional-from-interval-omission.md).
$\blacksquare$
