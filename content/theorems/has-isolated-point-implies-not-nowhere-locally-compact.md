---
name: Spaces with an isolated point are not nowhere locally compact
kind: implication
hypotheses:
- has-isolated-point
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.PolishSpaces.hasIsolatedPoint_not_nowhereLocallyCompact
---
## Statement

No space that [has an isolated point](../properties/has-isolated-point.md) is [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

An isolated singleton $\{x\}$ is compact and open, hence has nonempty interior. $\blacksquare$
