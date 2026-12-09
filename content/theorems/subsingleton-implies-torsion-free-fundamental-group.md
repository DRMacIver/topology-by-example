---
name: Subsingleton spaces have torsion-free fundamental group
kind: implication
hypotheses:
- subsingleton
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.subsingleton_torsionFreeFundamentalGroup
---
## Statement

Every space with [at most one point](../properties/subsingleton.md) has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

At every basepoint, $\pi_1(X, x)$ is trivial and hence torsion-free. $\blacksquare$
