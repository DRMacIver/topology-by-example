---
name: 'The principal families are dense in $W_\kappa(H)$'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.Wallman.denseRange_embed
concerns:
  properties: [t1]
references:
  - {source: bardyla-osipov-2020, locator: "Section 1, before Lemma 1"}
---
## Statement

If $H$ is [T₁](../properties/t1.md) and $\kappa$ is an infinite cardinal, the [principal embedding](bardyla-osipov-wallman-embedding.md) $j:H\to W_\kappa(H)$ has dense image.

## Proof

By the [closure formula](bardyla-osipov-wallman-closure.md), $\overline{j(H)}=[H]$. Every maximal centred family of closed sets contains $H$, so $[H]=W_\kappa(H)$. $\blacksquare$
