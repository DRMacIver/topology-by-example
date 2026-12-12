---
name: Weak local compactness and nowhere local compactness
kind: implication
hypotheses: [weakly-locally-compact, nowhere-locally-compact]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_weaklyLocallyCompact_nowhere
---
## Statement

A space that is both [weakly locally compact](../properties/weakly-locally-compact.md) and [nowhere locally compact](../properties/nowhere-locally-compact.md) has [at most one point](../properties/subsingleton.md).

## Proof

In fact it is empty, since a point would have a [compact neighbourhood with nonempty interior](nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact.md). $\blacksquare$
