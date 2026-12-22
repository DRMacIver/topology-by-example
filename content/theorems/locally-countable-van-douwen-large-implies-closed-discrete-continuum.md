---
name: A locally countable D-space of size at least $\mathfrak c$ has a closed discrete subset of size at least $\mathfrak c$
kind: implication
hypotheses: [van-douwen-d-space, locally-countable, ~cardinality-less-than-c]
conclusion: closed-discrete-continuum
status: lean
lean: TopologyByExample.closedDiscreteContinuum_of_vanDouwenD_locallyCountable
---
## Statement

Let $X$ be a [locally countable](../properties/locally-countable.md)
[D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.
If $X$ has [cardinality at least $\mathfrak c$](../properties/cardinality-less-than-c.md),
then $X$ has a [closed discrete subset of cardinality at least $\mathfrak c$](../properties/closed-discrete-continuum.md).

## Proof

Assign to each $x\in X$ a countable open neighbourhood $N(x)$. There is
a closed discrete subset $D$ such that $X=\bigcup_{d\in D}N(d)$. Hence
$$
\mathfrak c\le |X|\le |D|\cdot\aleph_0\le\max\{|D|,\aleph_0\}.
$$
Since $\mathfrak c$ is uncountable, $|D|\ge\mathfrak c$. $\blacksquare$
