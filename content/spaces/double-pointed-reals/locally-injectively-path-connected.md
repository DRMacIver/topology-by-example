---
value: true
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_real_prod_indiscrete
---
The sets $J \times \{0, 1\}$, where $J = (a, b)$ ranges over nonempty open intervals in
$\mathbb{R}$, form a base of open sets for $\mathbb{R} \times \{0, 1\}$. The
[construction of injective paths for the whole space](injectively-path-connected.md) stays inside each $J \times \{0, 1\}$:
for $(x, i)$ and $(y, j)$ with $x \ne y$ in $J$, the straight-line segment between $x$ and $y$
lies in $J$; for $(x, i)$ and $(x, j)$ with $i \ne j$ and $x \in J$, choose any $w \in J$ with
$w \ne x$ and use the linear path from $x$ to $w$ (with second coordinate $i$) on $[0, 1/2]$
and back from $w$ to $x$ (with second coordinate $j$) on $(1/2, 1]$. Thus every basic open set
$J \times \{0, 1\}$ is [injectively path connected](../../properties/injectively-path-connected.md), so
$\mathbb{R} \times \{0, 1\}$ is locally injectively path connected. $\blacksquare$
