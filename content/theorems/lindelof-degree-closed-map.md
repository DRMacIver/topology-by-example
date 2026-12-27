---
name: Bounding the Lindelöf degree using a closed map
kind: general
concerns: {properties: [lindelof]}
status: lean
lean: TopologyByExample.Cardinals.lindelofDegree_le_of_closedMap
---
## Statement

Let $f:X\to Y$ be closed. If $Y$ and every fibre of $f$ have
Lindelöf degree at most $\kappa$, then $L(X)\leq\kappa$.

## Proof

For each $y\in Y$ choose at most $\kappa$ members of a given
open cover of $X$ covering $f^{-1}(\{y\})$. Their union $U_y$
contains the preimage of the open neighbourhood
$Y\setminus f[X\setminus U_y]$ of $y$. At most $\kappa$
of these neighbourhoods cover $Y$. The corresponding families
cover $X$ and together have cardinality at most $\kappa$,
since $\kappa\geq L(Y)\geq\aleph_0$. $\blacksquare$
