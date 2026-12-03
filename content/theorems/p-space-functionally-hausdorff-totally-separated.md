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

Every [functionally Hausdorff](../properties/functionally-hausdorff.md) [P-space](../properties/p-space.md) is [totally separated](../properties/totally-separated.md).

## Proof

Let $x$ and $y$ be distinct points of a functionally Hausdorff P-space $X$, and choose a continuous function $f : X \to \mathbb{R}$ with $f(x) \ne f(y)$. Because $\mathbb{R}$ is first countable and T₁, the fibre $U = f^{-1}(\{f(x)\})$ is closed and [open](p-space-open-fibres.md) in $X$. Since $x \in U$ and $y \notin U$, the clopen set $U$ and its complement separate $x$ and $y$. $\blacksquare$
