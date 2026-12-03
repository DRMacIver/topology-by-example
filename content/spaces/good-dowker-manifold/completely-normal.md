---
value: false
status: lean
lean: TopologyByExample.GoodManifold.not_completelyNormalSpace
lean_proof: by exact TopologyByExample.GoodManifold.not_completelyNormalSpace required_pos_club_2d_guessing_2d_star
references:
- source: good-1996-dowker-manifolds
  locator: Example 3.3 and Claim 3.4, pp. 10–11
---
## Proof

Use the origin set $O$ and levels $O_n$ from the proof of
[failure of countable metacompactness](countably-metacompact.md). By the
stationary-set splitting theorem, choose disjoint stationary sets
$H,K\subseteq S_1\setminus\{0\}$. Their origin sets are separated in $O$:
each origin has a neighbourhood meeting its own level only at that origin.

Let $U$ be open in $O$ and contain all origins indexed by $H$. Then
$A=\{\beta:o_\beta\in U\cap O_0\}$ is uncountable. To see this, suppose
$A$ were bounded by $\gamma$. Club guessing applied to $S_0\setminus\{0\}$
gives a club of limits whose ladders meet that set cofinally. Choose
$\alpha\in H$ in this club above $\gamma$. The ladder-neighbourhood property
forces $U$ to contain a level-zero ladder origin with index greater than
$\gamma$, a contradiction. Countable subsets of $\omega_1$ are bounded,
so $A$ is uncountable.

Apply club guessing to $A$, and choose $\alpha\in K$ on the resulting club.
The ladder at $\alpha$ meets $A$ cofinally. Every neighbourhood of
$o_\alpha$ therefore meets $U\cap O_0$. In particular, every open set $V$
containing the origins indexed by $K$ intersects $U$.

Thus the two separated origin sets have no disjoint open neighbourhoods,
and $O$ is not completely normal. Since
[complete normality passes to subspaces](../../theorems/subspace-completely-normal.md),
$X$ is not completely normal. $\blacksquare$
