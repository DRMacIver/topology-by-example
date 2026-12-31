---
name: GO-spaces that are weakly locally contractible are k₂-spaces
kind: implication
hypotheses: [go-space, weakly-locally-contractible]
conclusion: k2-space
status: lean
lean: TopologyByExample.compactlyGenerated_of_go_of_weakLocalContractible
---
## Statement

Every [generalised ordered space](../properties/go-space.md) that is [weakly locally contractible](../properties/weakly-locally-contractible.md) is a [$k_2$-space](../properties/k2-space.md).

## Proof

Every [weakly locally contractible GO-space is first countable](go-space-weakly-locally-contractible-implies-first-countable.md), and every first-countable space is sequential and hence [compactly generated ($k_2$)](sequential-implies-k2-space.md). $\blacksquare$
