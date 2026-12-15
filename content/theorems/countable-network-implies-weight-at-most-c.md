---
name: A countable network bounds the weight by $\mathfrak c$
kind: implication
hypotheses: [countable-network]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.CountableNetwork.weightAtMostContinuum
---
## Statement

A space with a [countable network](../properties/countable-network.md) has
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Every open set is a union of network members. There are at most
$2^{\aleph_0}$ subfamilies of the network, so even the basis of all
open sets meets the bound. $\blacksquare$
