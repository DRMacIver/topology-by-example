---
name: GO-spaces that are weakly locally contractible are first countable
kind: implication
hypotheses: [go-space, weakly-locally-contractible]
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountable_of_go_of_weakLocalContractible
---
## Statement

Every [generalised ordered space](../properties/go-space.md) that is [weakly locally contractible](../properties/weakly-locally-contractible.md) is [first countable](../properties/first-countable.md).

## Proof

Every [weakly locally contractible GO-space is locally metrizable](go-space-weakly-locally-contractible-implies-locally-metrizable.md), and every [locally metrizable space is first countable](locally-metrizable-implies-first-countable.md). $\blacksquare$
