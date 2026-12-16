---
name: 'Compact subsets of CGWH spaces are closed'
kind: implication
hypotheses: [cgwh]
conclusion: kc-space
status: lean
lean: TopologyByExample.CompactTests.cgwh_kc
cross_ids:
  pi-base: [T000194]
---
## Statement

Every [CGWH](../properties/cgwh.md) space is a [KC-space](../properties/kc-space.md).

## Proof

Let $A$ be compact. Each compact Hausdorff subspace $K$ is closed
by weak Hausdorffness applied to its inclusion. Thus $A\cap K$ is
compact, being closed in $A$, and consequently closed in $K$.
Since [CGWH spaces are $k_3$-spaces](cgwh-implies-k3-space.md),
$A$ is closed. $\blacksquare$
