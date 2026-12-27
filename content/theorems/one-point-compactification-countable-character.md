---
name: Countable character at infinity
kind: general
concerns: {properties: [kc-space, hemicompact]}
status: lean
lean: TopologyByExample.SequenceCompactification.countablyGenerated_iff
---
## Statement

For a [KC](../properties/kc-space.md) space $X$, the added point of the [one-point compactification](../operators/one-point-compactification.md)
has a countable neighbourhood base if and only if $X$ is [hemicompact](../properties/hemicompact.md).

## Proof

The open neighbourhoods of the added point are the complements
of the closed compact subsets of $X$. Since $X$ is KC these are
exactly the complements of compact subsets. Taking complements
reverses inclusion, so a countable base of open neighbourhoods
corresponds precisely to a countable cofinal family of compact sets. $\blacksquare$
