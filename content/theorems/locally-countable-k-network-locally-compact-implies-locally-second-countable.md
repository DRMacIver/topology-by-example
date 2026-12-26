---
name: "Local countable $k$-networks in locally compact spaces"
kind: implication
hypotheses: [locally-countable-k-network, locally-compact]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.of_locallyCompact
---
## Statement

A [locally compact](../properties/locally-compact.md) space which
[locally has a countable $k$-network](../properties/locally-countable-k-network.md)
is [locally second countable](../properties/locally-second-countable.md).

## Proof

At each point take the interior of a neighbourhood with a countable
$k$-network. This open subspace is locally compact and inherits a countable
$k$-network. The interiors of finite unions of network members form a
countable base. Indeed, given a point in an open set, take a compact
neighbourhood of the point inside the open set and cover it by finitely
many network members still inside that open set. $\blacksquare$
