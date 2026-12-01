---
name: Compact Hausdorff spaces are realcompact
kind: implication
status: lean
lean: TopologyByExample.RealcompactSpace.of_compactSpace
references:
- source: gillman-jerison
  locator: Section 5.9
hypotheses:
- compact
- t2
conclusion: realcompact
---
## Statement

Every compact Hausdorff space is realcompact.

## Proof

Continuous real functions separate points of a compact Hausdorff space. The evaluation map into the product of real lines indexed by these functions is therefore continuous and injective. Its domain is compact and its codomain is Hausdorff, so it is a closed embedding. $\blacksquare$
