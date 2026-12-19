---
value: true
status: lean
lean: TopologyByExample.MarkerSum.MarkerDoubleSum.abelianHomeomorphismGroup
---
## Proof

Let $f$ be a homeomorphism of $X$. It [fixes $p$](homeomorphism-fixed-point-property.md), so it restricts, through $F$, to a homeomorphism $g$ of $W \times \{0, 1\}$. The quasi-component of $(x, i)$ in $W \times \{0, 1\}$ is $M \times \{i\}$, where $M$ is the quasi-component of $x$ in $W$. These have [one point, or are the sets $v_\mu(R_\mu)$](../marker-tree-sum-rigid/has-dispersion-point.md), whose sizes $m(\mu) \ge 2$ are pairwise different. Since $g$ maps quasi-components onto quasi-components, for each $i$ the continuous map sending $x$ to the first coordinate of $g(x, i)$ carries every $v_\mu(R_\mu)$ into itself. Such a self-map of $W$ [is the identity](../marker-tree-sum-rigid/rigid.md). So $g(x, i) = (x, \sigma_x(i))$ for a permutation $\sigma_x$ of $\{0, 1\}$. Permutations of a two-point set commute, and all homeomorphisms of $X$ fix $p$. So any two of them commute. $\blacksquare$
