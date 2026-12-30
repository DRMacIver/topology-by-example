---
name: Hereditary Lindelöfness from finite subproducts
kind: general
concerns:
  properties: [hereditarily-lindelof, powerfully-lindelof]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.LuzinBoolean.hereditarilyLindelof_pi
---
## Statement

Let $(X_i)_{i\in I}$ be a countable family of spaces. If every finite
subproduct is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
then the whole product is hereditarily Lindelöf.

## Proof

Take a family $\mathcal U$ of open sets in the product. For finite
$J\subseteq I$ write $\pi_J$ for the coordinate projection and put
$$
V_J(U)=\bigcup\{V\subseteq\prod_{j\in J}X_j:
       V\text{ is open and }\pi_J^{-1}(V)\subseteq U\}.
$$
Every $x\in U$ lies in a basic cylinder inside $U$, so for some finite
$J$ we have $\pi_J(x)\in V_J(U)$.

For each $J$, hereditary Lindelöfness of the finite subproduct gives
a countable $\mathcal U_J\subseteq\mathcal U$ such that the sets
$V_J(U)$ for $U\in\mathcal U_J$ have the same union as those for
$U\in\mathcal U$. There are only countably many $J$. The family
$\bigcup_J\mathcal U_J$ is countable and has the same union as
$\mathcal U$, which proves hereditary Lindelöfness. $\blacksquare$
