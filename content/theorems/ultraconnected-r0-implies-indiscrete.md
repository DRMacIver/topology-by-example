---
name: Ultraconnected R₀ spaces are indiscrete
kind: implication
hypotheses: [ultraconnected, r0]
conclusion: indiscrete
status: lean
lean: TopologyByExample.indiscreteTopology_of_ultraconnectedSpace_of_r0Space
cross_ids:
  pi-base: [T000109]
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space that is
[R₀](../properties/r0.md) is [indiscrete](../properties/indiscrete.md).

## Proof

Let $X$ be ultraconnected and R₀, and let $x, y \in X$. Choose
$z \in \overline{\{x\}} \cap \overline{\{y\}}$. By the R₀ property,
$x \in \overline{\{z\}}$. A point $u$ lies in $\overline{\{v\}}$ exactly when every
open set containing $u$ contains $v$. So an open set containing $x$ contains $z$,
since $x \in \overline{\{z\}}$, and then contains $y$, since
$z \in \overline{\{y\}}$. Exchanging the roles of $x$ and $y$, every open set
containing $y$ contains $x$. So any two points of $X$ lie in exactly the same open
sets, and $X$ is indiscrete by the equivalent form of
[indiscreteness](../properties/indiscrete.md). $\blacksquare$
