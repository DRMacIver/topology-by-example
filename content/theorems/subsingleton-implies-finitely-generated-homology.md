---
name: Subsingleton spaces have finitely generated homology
kind: implication
hypotheses:
- subsingleton
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CWComplexes.subsingleton_finitelyGeneratedHomology
---
## Statement

Every space with [at most one point](../properties/subsingleton.md) has [finitely generated homology](../properties/finitely-generated-homology.md).

## Proof

The total integral homology of the empty space is zero, and that of a one-point space is $\mathbb{Z}$ concentrated in degree $0$. $\blacksquare$
