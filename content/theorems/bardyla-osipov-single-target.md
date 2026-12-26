---
name: 'For each T₁ target a nontrivial regular countably compact T₁ domain admits only constant maps'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.exists_regular_countablyCompact_constant
concerns:
  properties: [regular, t1, countably-compact, subsingleton]
references:
  - {source: bardyla-osipov-2020, locator: "Theorem 3", note: "Applied with the pseudocharacter of the target."}
---
## Statement

For every [T₁](../properties/t1.md) space $R$ there is a [regular](../properties/regular.md) T₁ [countably compact](../properties/countably-compact.md) space $X$ with at least two points such that every continuous map $X\to R$ is constant.

## Proof

Take $\kappa$ to be the [pseudocharacter](bardyla-osipov-eventual.md) of $R$, the least infinite cardinal such that each singleton is an intersection of at most $\kappa$ open sets. Such a cardinal exists since each singleton is the intersection of the open complements of all other singletons. The [Bardyla–Osipov construction](bardyla-osipov-example.md) gives an infinite regular T₁ $\kappa$-bounded space $X$ on which every continuous map to $R$ is constant. Since $\kappa$ is infinite, [$\kappa$-boundedness implies countable compactness](bardyla-osipov-bounded.md). $\blacksquare$
