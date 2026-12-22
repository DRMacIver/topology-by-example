---
name: Weakly contractible spaces are acyclic
kind: implication
hypotheses: [weakly-contractible]
conclusion: acyclic
status: lean
lean: TopologyByExample.LocalHomotopy.acyclic_of_weak
---
## Statement

Every [weakly contractible](../properties/weakly-contractible.md)
space is [acyclic](../properties/acyclic.md).

## Proof

Such a space is [simply connected](weakly-contractible-implies-simply-connected.md)
and [aspherical](weakly-contractible-implies-aspherical.md), so
[its reduced homology vanishes](simply-connected-aspherical-implies-acyclic.md). $\blacksquare$
