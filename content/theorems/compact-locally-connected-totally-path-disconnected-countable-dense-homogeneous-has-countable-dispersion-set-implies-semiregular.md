---
name: Compact locally connected totally path disconnected countable dense homogeneous spaces with a countable dispersion set are semiregular
kind: implication
hypotheses:
  - compact
  - locally-connected
  - totally-path-disconnected
  - countable-dense-homogeneous
  - has-countable-dispersion-set
conclusion: semiregular
status: lean
lean: TopologyByExample.semiregular_of_compact_lc_tpd_cdh_countableDispersionSet
---
## Statement

Every [compact](../properties/compact.md), [locally connected](../properties/locally-connected.md), [totally path disconnected](../properties/totally-path-disconnected.md), [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space with a [countable dispersion set](../properties/has-countable-dispersion-set.md) is [semiregular](../properties/semiregular.md).

## Proof

Because $X$ is compact, every continuous real-valued function on $X$ has compact (hence bounded) image, so $X$ is pseudocompact. Because $X$ is totally path disconnected, it is [T₁](totally-path-disconnected-implies-t1.md) and hence [R₀](t1-implies-r0.md). These facts, local connectedness and the countable dispersion set
[give separability](locally-connected-pseudocompact-has-countable-dispersion-set-r0-implies-separable.md).

Let $x \in X$ and let $U$ be an open neighbourhood of $x$. Because $X$ is locally connected, the connected component $C$ of $x$ is clopen in $X$. It is compact because it is closed, and separable because it is open.
It also [inherits countable dense homogeneity](separable-cdh-inheritance-components.md)
from the separable space $X$. Intersecting a countable dispersion set of $X$
with $C$ gives one for $C$.

By [the connected case](compact-connected-separable-countable-dense-homogeneous-has-countable-dispersion-set-implies-t2.md), $C$ is Hausdorff. Since $C$ is compact and Hausdorff, it is regular and hence semiregular. Thus $C$ admits a regular open subset $R \subseteq C$ with $x \in R \subseteq U \cap C$. Because $C$ is closed in $X$, the closure of $R$ in $X$ agrees with its closure in $C$; because $C$ is open in $X$, the interior of that closure in $X$ agrees with its interior in $C$. Hence $R$ is regular open in $X$ with $x \in R \subseteq U$. Therefore the regular open sets form a basis for $X$, and $X$ is semiregular. $\blacksquare$
