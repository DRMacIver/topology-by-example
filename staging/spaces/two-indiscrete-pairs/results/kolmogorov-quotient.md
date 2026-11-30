---
name: The Kolmogorov quotient is discrete
status: lean
lean: TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pairSum
order: 1
---
## Statement

Call two points of $X$ *indistinguishable* when they have exactly the same neighbourhoods, and
let $q : X \to X_0$ be the quotient map onto the set $X_0$ of classes of indistinguishable
points, with the quotient topology (the *Kolmogorov quotient* of $X$). Then $X_0$ is discrete.

## Proof

The points $0$ and $1$ lie in exactly the same open sets, $\{0, 1\}$ and $X$, and so do $2$ and
$3$; the open set $\{0, 1\}$ contains $0$ but not $2$. So $X_0$ has the two points
$q(0) = q(1)$ and $q(2) = q(3)$. Their preimages $\{0, 1\}$ and $\{2, 3\}$ are open, so both
points of $X_0$ are open in the quotient topology, and $X_0$ is discrete. $\blacksquare$
