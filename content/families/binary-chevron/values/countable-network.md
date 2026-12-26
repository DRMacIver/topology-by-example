---
property: countable-network
value: true
when: [single, countable]
status: lean
lean: TopologyByExample.BinaryChevron.countableNetwork
---
There are countably many initial segments of $I$. Each is either $I$
or determined by its first missing coordinate. Take the sets obtained
by prescribing finitely many bits and requiring the domain to lie in
one of these initial segments. This countable family is a
[network](../../../properties/countable-network.md). Indeed, inside
$N(x,F)$ use the prescribed bits of $x$ on $F$ and require the domain
to lie in $D_x$. This excludes every strict extension of $x$.
$\blacksquare$
