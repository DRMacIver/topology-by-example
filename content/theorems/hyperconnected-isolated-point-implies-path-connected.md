---
name: A hyperconnected space with an isolated point is path connected
kind: implication
hypotheses: [hyperconnected, has-isolated-point]
conclusion: path-connected
status: lean
lean: TopologyByExample.pathPreconnectedSpace_of_preirreducibleSpace_of_hasIsolatedPoint
cross_ids:
  pi-base: [T000583, T000590, T000591, T000597]
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space that
[has an isolated point](../properties/has-isolated-point.md) is
[path connected](../properties/path-connected.md).

## Proof

Let $X$ be hyperconnected and let $p$ be an isolated point of $X$, so that
$\{p\}$ is open. Every point $x \in X$ lies in $\overline{\{p\}}$: an open set
containing $x$ is nonempty, so it meets the nonempty open set $\{p\}$, that is, it
contains $p$. So $\overline{\{p\}} = X$. By the theorem that
[a space with a point whose closure is the whole space is path connected](dense-point-path-connected.md),
$X$ is path connected. $\blacksquare$
