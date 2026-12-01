---
name: A locally compact second countable open part with closed discrete remainder gives countable metacompactness
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
concerns:
  properties: [countably-metacompact, t2]
---
## Statement

Let $X$ be Hausdorff and let $D$ be a closed discrete subset. If $X\setminus D$
is locally compact and second countable, then $X$ is countably metacompact.

## Proof

For any open set $U\subseteq X$, the set $U\cap D$ is closed in $X$.
The open subspace $U\setminus D$ of the locally compact second countable space
$X\setminus D$ is again locally compact and second countable, hence sigma
compact. Its compact subsets are compact in $X$ and therefore closed in $X$.
Thus $U$ is a countable union of closed subsets of $X$.

Taking complements, every closed subset of $X$ is a countable intersection of
open sets. The [closed-set criterion](closed-gdelta-implies-countably-metacompact.md)
now gives countable metacompactness. $\blacksquare$
