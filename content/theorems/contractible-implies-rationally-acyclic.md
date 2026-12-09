---
name: Contractible spaces are rationally acyclic
kind: implication
hypotheses:
- contractible
conclusion: rationally-acyclic
status: lean
lean: TopologyByExample.CWComplexes.contractible_rationallyAcyclic
---
## Statement

Every [contractible](../properties/contractible.md) space is [rationally acyclic](../properties/rationally-acyclic.md).

## Proof

A contractible space is path-connected and homotopy equivalent to a one-point space, so by homotopy invariance of singular homology $H_n(X; \mathbb{Q}) = 0$ for every $n \ge 1$. $\blacksquare$
