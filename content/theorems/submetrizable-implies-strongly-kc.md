---
name: Submetrizable spaces are strongly KC
kind: implication
hypotheses: [submetrizable]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.stronglyKC_of_submetrizable
---
## Statement

Every [submetrizable](../properties/submetrizable.md) space is
[strongly KC](../properties/strongly-kc.md).

## Proof

A countably compact subspace remains countably compact in a coarser
metrizable topology, since the identity map is continuous. A countably
compact metric space is sequentially compact and hence compact. The
subspace is therefore closed in the coarser Hausdorff topology, so it is
also closed in the original topology. $\blacksquare$
