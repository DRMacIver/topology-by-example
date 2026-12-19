---
value: false
status: lean
lean: TopologyByExample.LiphamMultiplied.DoubledPortNaturals.not_homogeneousSpace
---
## Proof

The points $r$ and $r'$ [have no disjoint neighbourhoods](t2.md). We show that a
point $q \in X \setminus \{r\}$ has disjoint neighbourhoods from every other
point $y$.

Since $X$ is [Hausdorff](../amalgam-port-bouquet-discrete-naturals/t2.md), there are disjoint open sets $U \ni q$ and $W$ of $X$,
with $r \notin U$, such that $y \in W$ if $y \in X$, and $r \in W$ if $y = r'$.
If $y \in X$, then $U$ and $W$ are disjoint neighbourhoods in $Y$. If $y = r'$,
then $U$ and $(W \setminus \{r\}) \cup \{r'\}$ are.

Hence no homeomorphism of $Y$ carries $q$ to $r$. $\blacksquare$
