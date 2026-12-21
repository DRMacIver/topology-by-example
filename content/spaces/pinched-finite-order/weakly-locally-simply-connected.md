---
value: false
status: lean
lean: TopologyByExample.EarringTorus.FiniteBase.not_weak
---
Every neighbourhood $V$ of $b(0)$ contains a whole small circle
of the initial earring. If $V$ contains the entire rim, projection
to $K$ takes its rim loop to the essential loop $a$.

Otherwise choose a missing rim point $b(s)$ with $0<s<1$. Collapse
$K$ to one point, leaving the collar and sheets unchanged away
from the attached end. This map of quotients is continuous and
the fibre over the missing rim point consists of that point alone.
The [circle retraction off a missing rim point](../earring-torus/weakly-locally-simply-connected.md)
works on this quotient as well. It uses only the sheet coordinate
and is constant on the base and collar. Composing gives a retraction
of $V$ onto the small circle. In either case $V$ contains a loop
that cannot contract in $V$. $\blacksquare$
