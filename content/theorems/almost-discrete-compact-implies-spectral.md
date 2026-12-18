---
name: 'Compact almost discrete spaces are spectral'
kind: implication
hypotheses: [almost-discrete, compact]
conclusion: spectral
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.spectral
cross_ids:
  pi-base: [T000606]
---
## Statement

Every compact almost discrete space is spectral.

## Proof

Let $p$ be the unique nonisolated point. The space is $T_0$, since
one of any two distinct points is isolated. Every set containing $p$
is closed and hence compact. A compact set missing $p$ is discrete
and therefore finite. Consequently compact sets are closed under
pairwise intersections. The open neighbourhoods of $p$ together with
the isolated singletons form a base of compact open sets.

Let $F$ be an irreducible closed set. If $F$ contains an isolated
point $x$, every open set meeting $F$ must meet $\{x\}$ by
irreducibility, so $F$ is the closure of $\{x\}$. Otherwise $F$
is the singleton $\{p\}$. Thus every irreducible closed set has a
generic point, as required. $\blacksquare$
