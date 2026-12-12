---
property: scott
value: true
status: lean
lean: TopologyByExample.RightOrderTopologies.scottTopologySpace
---
The specialisation order is the given linear order, since right rays
are upper sets and separate any two distinct points. If a supremum
belongs to a right ray, some member of the set already lies in that
ray. Thus the right order topology is contained in the Scott topology.

Conversely, take a proper Scott-open set $U$ and $x\in U$. If no open
right ray containing $x$ lies in $U$, each $a<x$ has a strictly larger
point outside $U$. Since $U$ is an upper set, $x$ is therefore the
supremum of its complement. That complement is nonempty and directed,
contradicting Scott openness. $\blacksquare$
