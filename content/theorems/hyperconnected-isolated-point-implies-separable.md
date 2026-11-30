---
name: A hyperconnected space with an isolated point is separable
kind: implication
hypotheses: [hyperconnected, has-isolated-point]
conclusion: separable
status: lean
lean: TopologyByExample.separableSpace_of_preirreducibleSpace_of_hasIsolatedPoint
cross_ids:
  pi-base: [T000592, T000597]
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space that
[has an isolated point](../properties/has-isolated-point.md) is
[separable](../properties/separable.md).

## Proof

Let $X$ be hyperconnected and let $p$ be an isolated point of $X$, so that
$\{p\}$ is open. Every point $x \in X$ lies in $\overline{\{p\}}$: an open set
containing $x$ is nonempty, so it meets the nonempty open set $\{p\}$, that is, it
contains $p$. So $\overline{\{p\}} = X$, and $\{p\}$ is a countable dense subset of
$X$. $\blacksquare$
