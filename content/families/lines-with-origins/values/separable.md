---
property: separable
value: true
status: lean
lean: TopologyByExample.LineWithOrigins.separableSpace
---
Let $D$ be the set of nonzero rational numbers, as points of the space; it is countable. Every
nonempty open set $U$ meets $D$. If $U$ contains a point $x \ne 0$, it contains an interval
$(x - \varepsilon, x + \varepsilon)$ with $\varepsilon < |x|$, which contains a nonzero rational
number. If $U$ contains an origin $0_i$, it contains $\{0_i\} \cup \{x : 0 < |x| < \varepsilon\}$
for some $\varepsilon > 0$, which contains a nonzero rational number. So $D$ is dense.
$\blacksquare$
