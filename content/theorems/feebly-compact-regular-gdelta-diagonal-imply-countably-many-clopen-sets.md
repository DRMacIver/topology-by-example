---
name: Counting clopen sets by semiregularization
kind: implication
hypotheses: [feebly-compact, regular-gdelta-diagonal]
conclusion: countably-many-clopen-sets
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.countablyManyClopenSets
---
## Statement

Every [feebly compact](../properties/feebly-compact.md) space with a
[regular $G_\delta$-diagonal](../properties/regular-gdelta-diagonal.md)
has [countably many clopen sets](../properties/countably-many-clopen-sets.md).

## Proof

A clopen set and its complement are regular open. Hence every clopen
set in $X$ is still clopen in its
[compact metrizable semiregularization](feebly-compact-regular-gdelta-diagonal-imply-submetrizable.md).
Fix a countable base in that coarser topology. Every clopen set is
compact there, so it is a finite union of basic open sets. There are
only countably many such unions. $\blacksquare$
