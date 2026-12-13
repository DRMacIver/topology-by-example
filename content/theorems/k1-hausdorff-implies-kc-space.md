---
name: '$k_1$-Hausdorff spaces are KC'
kind: implication
hypotheses: [k1-hausdorff]
conclusion: kc-space
status: lean
lean: TopologyByExample.CompactTests.k1h_kc
---
## Statement

$k_1$-Hausdorff spaces are KC.

## Proof

If $A$ is compact and $x\notin A$, then $A\cup\{x\}$ is a compact
Hausdorff subspace. Thus $A$ is closed there, so $x$ has a neighbourhood
in the whole space disjoint from $A$. $\blacksquare$
