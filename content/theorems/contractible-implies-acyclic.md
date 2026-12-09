---
name: Contractible spaces are acyclic
kind: implication
hypotheses:
- contractible
conclusion: acyclic
status: lean
lean: TopologyByExample.CWComplexes.contractible_acyclic
---
## Statement

Every [contractible](../properties/contractible.md) space is [acyclic](../properties/acyclic.md).

## Proof

A contractible space is homotopy equivalent to a one-point space and is therefore path-connected; by homotopy invariance of singular homology, its integral singular homology groups $H_n(X; \mathbb{Z})$ vanish in every positive degree $n \ge 1$. $\blacksquare$
