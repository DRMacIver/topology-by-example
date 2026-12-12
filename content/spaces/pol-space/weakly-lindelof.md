---
value: false
status: lean
lean: TopologyByExample.Pol.not_weaklyLindelof
---
The sets $B_\xi$ cover Pol's space since every sequence of countable ordinals
has a [countable upper bound](../omega-one/results/countable-sets-bounded.md)
and we can take its successor for $\xi$.

Given countably many of these sets, choose a countable ordinal $\eta$
bounding their indices. Their union lies in $B_\eta$, which is closed
because each coordinate condition $x(n)<\eta$ is closed. The constant
sequence with value $\eta$ lies outside $B_\eta$, so the union cannot be
dense. $\blacksquare$
