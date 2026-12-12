---
name: Locally pseudometrizable spaces are R₀
kind: implication
hypotheses: [locally-pseudometrizable]
conclusion: r0
status: lean
lean: TopologyByExample.LocallyPseudoMetrizableSpace.r0
---
## Statement

Locally pseudometrizable spaces are R₀.

## Proof

Suppose $y$ belongs to the closure of $\{x\}$. Any pseudometrizable
neighbourhood of $y$ contains $x$, so $x$ and $y$ have distance zero
there. Every open set containing $x$ therefore contains $y$ as well,
by restricting it to this neighbourhood. $\blacksquare$
