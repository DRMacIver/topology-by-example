---
name: Acyclic spaces have trivial first homology
kind: implication
hypotheses:
- acyclic
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.CWComplexes.acyclic_trivialFirstHomology
---
## Statement

Every [acyclic](../properties/acyclic.md) space has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

Vanishing of $H_n(X; \mathbb{Z})$ for all $n \ge 1$ includes $H_1(X; \mathbb{Z}) = 0$. $\blacksquare$
