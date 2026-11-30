---
property: locally-compact
value: true
status: lean
lean: TopologyByExample.LineWithOrigins.locallyCompactSpace
---
We show that every neighbourhood $N$ of a point $q$ contains a compact neighbourhood of $q$.
Each map $\varphi_i$ is continuous, being the composite of the inclusion of
$\mathbb{R} \times \{i\}$ in $\mathbb{R} \times I$ and the quotient map, so it maps closed
bounded intervals to compact sets. If $q = x$ with $x \ne 0$, then $N$ contains an interval
$(x - 2\delta, x + 2\delta)$ with $2\delta < |x|$, and so the compact interval
$[x - \delta, x + \delta]$, a neighbourhood of $x$. If $q = 0_i$, then $N$ contains
$\{0_i\} \cup \{x : 0 < |x| < 2\delta\}$ for some $\delta > 0$, and so the compact set
$\varphi_i([-\delta, \delta])$, which contains the neighbourhood
$\{0_i\} \cup \{x : 0 < |x| < \delta\}$ of $0_i$. $\blacksquare$
