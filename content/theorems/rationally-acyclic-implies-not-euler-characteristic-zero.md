---
name: Rationally acyclic spaces do not have Euler characteristic zero
kind: implication
hypotheses:
- rationally-acyclic
conclusion: ~euler-characteristic-zero
status: lean
lean: TopologyByExample.CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero
---
## Statement

No [rationally acyclic](../properties/rationally-acyclic.md) space has [Euler characteristic zero](../properties/euler-characteristic-zero.md).

## Proof

A rationally acyclic space is path-connected, so $\dim_{\mathbb{Q}} H_0(X; \mathbb{Q}) = 1$, while $H_n(X; \mathbb{Q}) = 0$ for every $n \ge 1$. Its Euler characteristic is therefore $1 \ne 0$. $\blacksquare$
