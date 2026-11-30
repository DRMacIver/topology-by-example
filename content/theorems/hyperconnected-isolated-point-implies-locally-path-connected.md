---
name: A hyperconnected space with an isolated point is locally path connected
kind: implication
hypotheses: [hyperconnected, has-isolated-point]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_preirreducibleSpace_of_hasIsolatedPoint
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space that
[has an isolated point](../properties/has-isolated-point.md) is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Let $X$ be hyperconnected and let $p$ be an isolated point of $X$, so that
$\{p\}$ is open. Every point $x \in X$ lies in $\overline{\{p\}}$: an open set
containing $x$ is nonempty, so it meets the nonempty open set $\{p\}$, that is, it
contains $p$. So $\overline{\{p\}} = X$. By the theorem that
[a space with a point whose closure is the whole space is locally path connected](dense-point-locally-path-connected.md),
$X$ is locally path connected. $\blacksquare$
