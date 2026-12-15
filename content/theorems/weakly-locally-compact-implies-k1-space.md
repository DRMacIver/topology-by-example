---
name: Weakly locally compact spaces are $k_1$-spaces
kind: implication
hypotheses: [weakly-locally-compact]
conclusion: k1-space
status: lean
lean: CompactlyCoherentSpace.of_weaklyLocallyCompactSpace
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
space is a [$k_1$-space](../properties/k1-space.md).

## Proof

Suppose $U$ has relatively open intersection with every compact subset.
At each $x\in U$ choose a compact neighbourhood $K$ of $x$. Then $U\cap K$
contains $V\cap K$ for some open neighbourhood $V$ of $x$. Thus $U$
is a neighbourhood of each of its points. $\blacksquare$
