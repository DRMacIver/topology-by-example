---
name: Sobriety of an ultrafilter extension with Hausdorff fibre
kind: general
concerns:
  properties: [sober, t1, t2]
status: lean
lean: TopologyByExample.UltrafilterFibre.soberSpace
---
## Statement

Let $X$ be Hausdorff and $p$ a free ultrafilter on $\mathbb N$.
Then the [ultrafilter extension](ultrafilter-fibre.md) $E_p(X)$
is [sober](../properties/sober.md).

## Proof

Each singleton in $X$ is closed since $X$ is a closed subspace.
Natural numbers are closed points as well, since $p$ contains
every cofinite set. An irreducible closed set meeting $\mathbb N$
is a singleton, for an isolated natural number and its complement
are disjoint open sets. An irreducible closed set contained in $X$
is a singleton by Hausdorffness. Thus each irreducible closed set
is the closure of its unique point. $\blacksquare$
