---
name: 'A characterisation of T₁ spaces by constancy of maps from regular $\kappa$-bounded spaces'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.t1Space_iff_exists_kappaBounded
concerns:
  properties: [regular, t1, finite]
references:
  - {source: bardyla-osipov-2020, locator: "Theorem 5", note: 'With the quantifier over infinite $\kappa$.'}
---
## Statement

A space $R$ is [T₁](../properties/t1.md) if and only if for every cardinal $\kappa$ there exists an infinite [regular](../properties/regular.md) T₁ [$\kappa$-bounded](bardyla-osipov-bounded.md) space $X$ such that every continuous map $X\to R$ is constant.

## Proof

*If $R$ is T₁.* Let $\lambda$ be the larger of $\kappa$ and the [pseudocharacter](bardyla-osipov-eventual.md) of $R$, the least infinite cardinal bounding the number of open sets needed to express each singleton as an intersection. This bound exists because the complements of singletons are open. By the [Bardyla–Osipov theorem](bardyla-osipov-example.md) some infinite regular T₁ $\lambda$-bounded space $X$ admits only constant continuous maps to every T₁ space of pseudocharacter at most $\lambda$, in particular to $R$. Since $\kappa\le\lambda$, the space $X$ is $\kappa$-bounded.

*The existence of the domains implies that $R$ is T₁.* Take such a space $X$ for $\kappa=\aleph_0$. The complement of a singleton in $X$ is a nonempty proper open set, since $X$ is infinite and T₁. If $R$ failed T₁ there would be a [nonconstant continuous map](bardyla-osipov-nonconstant.md) $X\to R$, contrary to the choice of $X$. $\blacksquare$
