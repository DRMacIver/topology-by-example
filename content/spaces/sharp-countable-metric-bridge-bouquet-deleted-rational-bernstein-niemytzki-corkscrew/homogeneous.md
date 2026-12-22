---
value: false
status: lean
lean: TopologyByExample.LiphamSharp.CountableRatCorkscrew.not_homogeneousSpace
---
## Proof

A point $(b,y)$ with $y\in Y\setminus P$ has the open neighbourhood $c_b(Y\setminus P)$, which is homeomorphic to a subspace of the [metrizable](../countable-metric-bridge-tree/metrizable.md) space $Y$.

On the other hand, let $b_0$ be the ideal end of the [deleted corkscrew](../deleted-rational-bernstein-niemytzki-corkscrew/index.md) $B$, and suppose that $V$ is a completely regular open neighbourhood of $b_0$. The corkscrew $B$ is regular and the undeleted corkscrew is Hausdorff, so there is a closed neighbourhood $C\subseteq V$ of $b_0$ disjoint from a neighbourhood of the deleted end in the undeleted corkscrew. Take a continuous $g:V\to I$ with $g(b_0)=1$ that vanishes outside the interior of $C$. Extended by $0$, it is a continuous function on the undeleted corkscrew which takes the value $1$ at one end and $0$ at the other. That is impossible, as [every continuous real function agrees at the two ends](../deleted-rational-bernstein-niemytzki-corkscrew/completely-regular.md). So $V$ is not completely regular, and in particular not metrizable. Since $B$ is a subspace of $X$ and [subspaces of metrizable spaces are metrizable](../../theorems/subspace-metrizable.md), no open neighbourhood of $b_0$ in $X$ is metrizable either. So no homeomorphism of $X$ takes $(b,y)$ to $b_0$. $\blacksquare$
