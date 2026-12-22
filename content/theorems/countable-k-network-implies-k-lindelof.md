---
name: 'A space with a countable $k$-network is $k$-Lindelöf'
kind: implication
hypotheses: [countable-k-network]
conclusion: k-lindelof
status: lean
lean: TopologyByExample.NetworkPairs.kLindelof
---
## Statement

A space with a countable $k$-network is $k$-Lindelöf.

## Proof

Given a [$k$-cover](../properties/k-lindelof.md), consider the countably
many finite unions of members of a [countable $k$-network](../properties/countable-k-network.md).
Whenever such a union lies inside a cover member, choose one containing it.

Each compact set lies in an original cover member, hence in a finite
union of network members contained in that open set. The cover member
chosen for this union contains the compact set. $\blacksquare$
