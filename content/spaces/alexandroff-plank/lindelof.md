---
value: false
status: lean
lean: TopologyByExample.AlexandroffPlank.not_lindelofSpace
---
[The bottom edge $B$ is closed](results/not-separated.md). A closed subset of a Lindelöf space is
Lindelöf: an open cover of it, together with its complement, covers the space. So if $X$ were
Lindelöf, so would be $B$, and so would be its image under the continuous first projection, the
subspace $\omega_1$ of $[0, \omega_1]$, which carries the topology of $\omega_1$.
But the sets $[0, \alpha]$, $\alpha < \omega_1$,
[are open in $\omega_1$](../omega-one/results/closed-initial-segments-open.md) and cover it, and any
countably many of them have a union bounded by a countable ordinal, since
[countable sets of countable ordinals are bounded](../omega-one/results/countable-sets-bounded.md);
as [$\omega_1$ has no greatest element](../omega-one/results/no-greatest-element.md), no countable
subfamily covers it. $\blacksquare$
