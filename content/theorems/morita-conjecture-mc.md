---
name: Morita's conjecture M(c)
kind: general
status: lean
lean: TopologyByExample.OpenProblemTheorems.morita_M_c
concerns:
  properties: [normal, t1, countably-paracompact, metrizable, sigma-locally-compact]
  operators: [product]
---
## Statement

If $X$ is a [normal](../properties/normal.md) [$T_1$](../properties/t1.md) space such that $X \times Y$ is normal for every normal $T_1$ [countably paracompact](../properties/countably-paracompact.md) space $Y$, then $X$ is [metrizable](../properties/metrizable.md) and [$\sigma$-locally compact](../properties/sigma-locally-compact.md).

## Proof

Every normal $T_1$ space whose product with every metrizable space is normal is countably paracompact, so $X$ is metrizable by [Morita's conjecture M(b)](morita-conjecture-mb.md). Testing $X$ against appropriate countably paracompact normal $T_1$ spaces further forces $X$ to be $\sigma$-locally compact by the theorem of Chiba, Przymusiński, and Rudin. $\blacksquare$
