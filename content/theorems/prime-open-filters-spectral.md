---
name: 'The space of prime filters of open sets is spectral'
kind: transfer
operator: prime-open-filters
clauses:
  - [result.spectral]
status: lean
lean: TopologyByExample.OpenSpectrum.spectral
---
## Statement

For every space $X$, the [space of prime filters of open sets](../operators/prime-open-filters.md)
of $X$ is [spectral](../properties/spectral.md).

## Proof

The basic opens $D(U)$ distinguish distinct filters. Given an
ultrafilter $\mathcal L$ on the spectrum, the open sets $V$ with
$D(V)\in\mathcal L$ form a prime filter $p$, since $D$ preserves finite
unions and intersections, the empty set and the whole space.
Every basic neighbourhood of $p$ belongs to $\mathcal L$, so $\mathcal L$
converges to $p$. Whenever $D(U)\in\mathcal L$ we have $p\in D(U)$,
proving that each $D(U)$ is compact. These include the whole space.
Every compact open set is a finite union of basic opens, so intersections
of two compact opens are compact.

For an irreducible closed set $C$, take the open sets $U$ for which
$D(U)$ meets $C$. They form a prime filter $q$, with closure under
intersection following from irreducibility. Every neighbourhood of
$q$ meets $C$, so $q\in C$. At each point of $C$, every basic
neighbourhood contains $q$. Thus $\overline{\{q\}}=C$. $\blacksquare$
