---
name: A locally compact second countable open part with closed discrete remainder gives countable metacompactness
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
concerns:
  properties: [countably-metacompact, t2]
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md) space and let $D \subseteq X$ be a closed discrete subset. If $X \setminus D$ is [locally compact](../properties/locally-compact.md) and [second countable](../properties/second-countable.md), then $X$ is [countably metacompact](../properties/countably-metacompact.md).

## Proof

Let $U \subseteq X$ be open. Because $D$ is discrete and closed in $X$, every subset of $D$ is closed in $X$; in particular, $U \cap D$ is closed in $X$. The open subspace $U \setminus D$ of the locally compact second-countable space $X \setminus D$ is again locally compact and second countable, and is therefore $\sigma$-compact (covered by countably many compact sets). Since $X$ is Hausdorff, each of these compact subsets is closed in $X$. Hence $U = (U \cap D) \cup (U \setminus D)$ is a countable union of closed subsets of $X$.

Taking complements, every closed subset of $X$ is a $G_\delta$ set. By the [closed $G_\delta$ criterion](closed-gdelta-implies-countably-metacompact.md), $X$ is countably metacompact. $\blacksquare$
