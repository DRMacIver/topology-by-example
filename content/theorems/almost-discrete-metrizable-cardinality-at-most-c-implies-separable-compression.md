---
name: 'Almost discrete metrizable spaces with at most $\mathfrak c$ points have a separable compression'
kind: implication
hypotheses: [almost-discrete, metrizable, cardinality-at-most-c]
conclusion: separable-compression
status: lean
lean: TopologyByExample.separableCompression_of_almostDiscrete
---
## Statement

An [almost discrete](../properties/almost-discrete.md) [metrizable](../properties/metrizable.md) space with [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md) has a [coarser separable metrizable topology](../properties/separable-compression.md).

## Proof

Let $d$ be a metric for the topology of $X$, let $p$ be the only point that is not isolated, and let $j : X \to [0, 1]$ be an
injection. Define $f : X \to \mathbb R^2$ by $f(x) = (d(x, p), d(x, p)\,j(x))$. If $f(x) = f(y)$, then
$d(x, p) = d(y, p)$. If this number is $0$, then $x = p = y$. Otherwise $j(x) = j(y)$, and so $x = y$. Hence $f$ is injective. It is
continuous at every isolated point, and it is continuous at $p$ because both coordinates of $f(x)$ lie between $0$ and
$d(x, p)$. So the topology on $X$ for which $f$ is an embedding into $\mathbb R^2$ is coarser than the given one. It is separable and metrizable, since every
subspace of $\mathbb R^2$ is. $\blacksquare$
