---
name: Compactness from fixed points in locally path connected spaces with a compact exhaustion
kind: implication
hypotheses: [t2, locally-compact, locally-path-connected, sigma-compact, fixed-point-property]
conclusion: compact
status: lean
lean: TopologyByExample.FixedPointProperty.compactSpace_of_sigmaCompact
---
## Statement

A [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space which is
[locally path connected](../properties/locally-path-connected.md)
and [$\sigma$-compact](../properties/sigma-compact.md) is compact
if it has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Such a space $X$ is nonempty and connected, since a separation gives
a fixed-point-free map by sending each side to a point of the other.
Choose an exhaustion by nonempty compact sets $K_n$ with
$K_n\subseteq\operatorname{int}K_{n+1}$. Suppose $X$ is not compact.

Only finitely many components of $X\setminus K_n$ meet
$X\setminus K_{n+1}$. Indeed, each such component has closure meeting
$K_n$, since otherwise it would be clopen in $X$. It consequently
meets the frontier of $K_{n+1}$. This compact frontier is covered by
the disjoint open components of $X\setminus K_n$ and thus meets only
finitely many.

The indicated finite collection is nonempty at each level, and
each component counted at the next level lies in one counted here.
König's lemma gives a nested sequence $U_n$ of such components.
Choose $x_n\in U_n$ and join $x_n$ to $x_{n+1}$ inside $U_n$, using
local path connectedness. These
[escaping paths](escaping-paths-fixed-point.md) contradict the
fixed-point property, since a locally compact Hausdorff space is
completely regular and a $k_1$-space. $\blacksquare$
