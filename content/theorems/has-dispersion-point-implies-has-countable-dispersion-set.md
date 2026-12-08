---
name: Spaces with a dispersion point have a countable dispersion set
kind: implication
hypotheses:
- has-dispersion-point
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.PolishSpaces.hasDispersionPoint_hasCountableDispersionSet
---
## Statement

Every space that [has a dispersion point](../properties/has-dispersion-point.md) [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

If $p$ is a dispersion point, the singleton $\{p\}$ is countable and its complement is totally disconnected. $\blacksquare$
