---
name: Subsingleton spaces have torsion-free homology
kind: implication
hypotheses:
- subsingleton
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CWComplexes.subsingleton_torsionFreeHomology
---
## Statement

Every space with [at most one point](../properties/subsingleton.md) has [torsion-free homology](../properties/torsion-free-homology.md).

## Proof

The empty space has all homology groups trivial, and a one-point space has $H_0 \cong \mathbb{Z}$ and all higher homology groups trivial; in both cases every $H_n(X; \mathbb{Z})$ is torsion-free. $\blacksquare$
