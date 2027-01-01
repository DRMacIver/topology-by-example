---
name: 'Local countable $k$-networks give countable $cs^*$-character'
kind: general
concerns:
  properties: [locally-countable-k-network, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.csStar
---
## Statement

Every space that [locally has a countable $k$-network](../properties/locally-countable-k-network.md)
has [countable $cs^*$-character](transversal-network-tests.md).

## Proof

Fix $x$ and take a neighbourhood $V$ with a countable $k$-network.
Use the [result for a single $k$-network](countable-k-network-cs-star.md)
in $V$. An infinite set converging to $x$ in the ambient space has
all but finitely many of its points in $V$. Apply the network in $V$
to the intersection of this set with $V$ and to the restriction of
the open neighbourhood in question. $\blacksquare$
