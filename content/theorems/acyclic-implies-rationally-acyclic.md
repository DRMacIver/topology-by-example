---
name: Acyclic spaces are rationally acyclic
kind: implication
hypotheses:
- acyclic
conclusion: rationally-acyclic
status: lean
lean: TopologyByExample.CWComplexes.acyclic_rationallyAcyclic
---
## Statement

Every [acyclic](../properties/acyclic.md) space is [rationally acyclic](../properties/rationally-acyclic.md).

## Proof

Since $\mathbb{Q}$ is flat as a $\mathbb{Z}$-module, extending scalars from $\mathbb{Z}$ to $\mathbb{Q}$ preserves exactness of the singular chain complex in every positive degree, so $H_n(X; \mathbb{Z}) = 0$ implies $H_n(X; \mathbb{Q}) = 0$ for every $n \ge 1$. $\blacksquare$
