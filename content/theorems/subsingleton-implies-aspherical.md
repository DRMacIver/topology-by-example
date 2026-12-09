---
name: Subsingleton spaces are aspherical
kind: implication
hypotheses:
- subsingleton
conclusion: aspherical
status: lean
lean: TopologyByExample.CWComplexes.subsingleton_aspherical
---
## Statement

Every space with [at most one point](../properties/subsingleton.md) is [aspherical](../properties/aspherical.md).

## Proof

Every continuous map into a space with at most one point is unique, so all higher homotopy groups $\pi_n(X, x)$ ($n \ge 2$) are trivial. $\blacksquare$
