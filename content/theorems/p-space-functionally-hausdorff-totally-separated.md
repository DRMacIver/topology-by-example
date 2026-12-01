---
name: Functionally Hausdorff P-spaces are totally separated
kind: implication
status: lean
lean: TopologyByExample.PSpace.totallySeparatedSpace
references:
- source: misra-1972
  locator: Corollary 5.2; the fibre argument gives total separation
hypotheses:
- p-space
- functionally-hausdorff
conclusion: totally-separated
---
## Statement

Every functionally Hausdorff P-space is totally separated.

## Proof

For distinct $x,y$, choose a continuous real function $f$ with $f(x)\ne f(y)$. The fibre $f^{-1}(\{f(x)\})$ is closed and [open](p-space-open-fibres.md). It contains $x$ and excludes $y$, so it and its complement separate the two points. $\blacksquare$
