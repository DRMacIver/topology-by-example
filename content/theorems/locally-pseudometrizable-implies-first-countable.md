---
name: Locally pseudometrizable spaces are first countable
kind: implication
hypotheses: [locally-pseudometrizable]
conclusion: first-countable
status: lean
lean: TopologyByExample.LocallyPseudoMetrizableSpace.firstCountable
---
## Statement

Locally pseudometrizable spaces are first countable.

## Proof

In a pseudometrizable neighbourhood of $x$, the balls about $x$ of
radii $1/n$ for positive integers $n$ form a neighbourhood base.
Each is a neighbourhood in the whole space as well, and they refine
every neighbourhood of $x$ there. $\blacksquare$
