---
property: locally-path-connected
value: true
status: lean
lean: TopologyByExample.LineWithOrigins.locallyPathConnectedSpace
---
We show that every point has a neighbourhood base of path connected sets. Each map $\varphi_i$ is
continuous, being the composite of the inclusion of $\mathbb{R} \times \{i\}$ in
$\mathbb{R} \times I$ and the quotient map, so it maps intervals to path connected sets. A point
$x \ne 0$ has the neighbourhood base of intervals $(x - \varepsilon, x + \varepsilon)$ with
$\varepsilon < |x|$, each path connected. An origin $0_i$ has the neighbourhood base of sets
$\{0_i\} \cup \{x : 0 < |x| < \varepsilon\} = \varphi_i((-\varepsilon, \varepsilon))$, each path
connected as the image of an interval. $\blacksquare$
