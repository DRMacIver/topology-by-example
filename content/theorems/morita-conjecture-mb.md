---
name: Morita's conjecture M(b)
kind: general
status: lean
lean: TopologyByExample.OpenProblemTheorems.morita_M_b
concerns:
  properties: [normal, t1, metrizable]
  operators: [product]
---
## Statement

If $X$ is a [normal](../properties/normal.md) [$T_1$](../properties/t1.md) space such that $X \times Y$ is normal for every normal $T_1$ space $Y$ whose product with every [metrizable](../properties/metrizable.md) space is normal, then $X$ is metrizable.

## Proof

Testing $X$ against normal $T_1$ spaces whose products with all metrizable spaces remain normal forces $X$ to be metrizable by the theorem of Balogh, Chiba, Przymusiński, and Rudin. $\blacksquare$
