---
name: 'Universal display of triples reduces to the cofinite ideal alone'
kind: general
status: lean
lean: TopologyByExample.Alpha.RowGraphs.universal_iff
---
## Statement

Take [ideals](transversal-single-ideal.md) on $\mathbb N$ containing
all finite sets, with the full ideal allowed. The following are
equivalent.

1. For every nested triple $B\subseteq H\subseteq T$ some point
   of some space [displays $(B,H,T)$](alpha-triple-tests.md).
2. Every ideal $B$ has the form
   [$\mathcal B(F)$](alpha-row-restrictions.md) for some
   $F\subseteq\mathbb N^{\mathbb N}$.

## Proof

*From individual ideals to triples.* For any prescribed triple,
both $B$ and $H$ have the required form. This
[suffices for a display](alpha-triple-adjustment.md) with any
$T$ containing $H$.

*From triples to individual ideals.* Apply 1 to $(B,B,B)$.
Its first coordinate is a cofinite row ideal and hence has
the required form by the [restriction criterion](alpha-row-restrictions.md).
$\blacksquare$

## The role of the pseudo-intersection number

Either condition implies $\mathfrak p=\mathfrak b$. Indeed, every
ideal then occurs as a cofinite row ideal, so
[every ideal is closed below $\mathfrak b$](alpha-row-closure.md).
This is [equivalent to $\mathfrak p=\mathfrak b$](alpha-row-pseudo-intersections.md).

Consequently, when the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$ equals the continuum $\mathfrak c$, condition 1 holds
exactly when the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$ equals $\mathfrak c$. Necessity follows from the
preceding paragraph. Sufficiency follows from the
[optimal realisation theorem](alpha-triple-realization.md).
$\blacksquare$

Further restrictions come from the
[$\pi$-character of the remainder](alpha-row-remainder.md).
Under the [Cohen trace hypothesis](../axioms/cohen-row-traces.md),
$\mathfrak p=\mathfrak b$ holds and [condition 1 fails](alpha-triple-cohen.md).
