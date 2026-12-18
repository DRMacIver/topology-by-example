---
name: 'Weakly locally compact $k_1$-Hausdorff spaces are Hausdorff'
kind: implication
hypotheses: [weakly-locally-compact, k1-hausdorff]
conclusion: t2
status: lean
lean: TopologyByExample.CompactTests.weak_k1h_t2
cross_ids:
  pi-base: [T000423]
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md) [$k_1$-Hausdorff](../properties/k1-hausdorff.md) space is Hausdorff.

## Proof

Given distinct points, take the union of compact neighbourhoods of the two. This compact set is Hausdorff, so its interior is an open Hausdorff subspace containing both points. Disjoint open neighbourhoods there are open in the whole space. $\blacksquare$
