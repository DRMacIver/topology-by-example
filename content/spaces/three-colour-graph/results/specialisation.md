---
name: Specialisation in the three-colour graph
status: lean
lean: TopologyByExample.ThreeColourGraph.closure_singleton
order: 1
---
## Statement

In the [three-colour graph](../index.md), vertices and $\omega$ are
closed points. The closure of each edge consists of that edge and
its two endpoints.

## Proof

Each proposed closure has open complement. The complement is cofinite,
and any vertex in it has all its incident edges there too. Conversely
every neighbourhood of an endpoint contains the edge by definition.
$\blacksquare$
