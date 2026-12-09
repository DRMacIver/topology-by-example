---
name: Subsingleton spaces have trivial first homology
kind: implication
hypotheses:
- subsingleton
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.CWComplexes.subsingleton_trivialFirstHomology
---
## Statement

Every space with [at most one point](../properties/subsingleton.md) has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

Both the empty space and a one-point space have $H_1(X; \mathbb{Z}) = 0$. $\blacksquare$
