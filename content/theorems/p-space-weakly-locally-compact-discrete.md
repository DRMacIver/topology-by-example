---
name: Weakly locally compact T1 P-spaces are discrete
kind: implication
status: lean
lean: TopologyByExample.PSpace.discreteTopology_of_weaklyLocallyCompactSpace
references:
- source: misra-1972
  locator: Proposition 4.1 and the following discussion
hypotheses:
- p-space
- t1
- weakly-locally-compact
conclusion: discrete
---
## Statement

Every weakly locally compact T₁ P-space is discrete.

## Proof

Each point has a compact neighbourhood $K$. As a subspace, $K$ is a T₁ P-space, and compactness makes it countably compact. Therefore $K$ is [finite](p-space-countably-compact-finite.md). Removing its other finitely many points leaves a neighbourhood consisting of the original point alone, because finite sets are closed in a T₁ space. Thus every singleton is open. $\blacksquare$
