---
name: Subsingleton spaces have finite fundamental group
kind: implication
hypotheses:
- subsingleton
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.subsingleton_finiteFundamentalGroup
---
## Statement

Every space with [at most one point](../properties/subsingleton.md) has [finite fundamental group](../properties/finite-fundamental-group.md).

## Proof

At every basepoint, $\pi_1(X, x)$ has a single element and is therefore finite. $\blacksquare$
