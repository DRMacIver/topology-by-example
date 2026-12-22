---
name: 'Almost discrete metrizable spaces with $\mathfrak c$ points have a closed discrete subset of cardinality $\mathfrak c$'
kind: implication
hypotheses: [almost-discrete, metrizable, cardinality-c]
conclusion: closed-discrete-continuum
status: lean
lean: TopologyByExample.exists_closed_discrete_of_almostDiscrete
---
## Statement

An [almost discrete](../properties/almost-discrete.md) [metrizable](../properties/metrizable.md) space with [exactly $\mathfrak c$ points](../properties/cardinality-c.md) has a [closed discrete subset of cardinality $\mathfrak c$](../properties/closed-discrete-continuum.md).

## Proof

Let $d$ be a metric for the topology of $X$, and let $p$ be the only point that is not isolated. For $n \in \mathbb N$ let
$D_n = \{x \in X : d(x, p) \ge 1/(n + 1)\}$. This set is closed, and it is discrete, because it consists of isolated points of $X$. We have
$X = \{p\} \cup \bigcup_n D_n$. If every $D_n$ had fewer than $\mathfrak c$ points, then by König's theorem $X$ would have fewer than
$\mathfrak c^{\aleph_0} = \mathfrak c$ points. So some $D_n$ has $\mathfrak c$ points. $\blacksquare$
