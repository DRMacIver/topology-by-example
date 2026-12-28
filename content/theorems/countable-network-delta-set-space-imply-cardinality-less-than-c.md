---
name: 'A $\Delta$-space with a countable network is smaller than the continuum'
kind: implication
hypotheses: [countable-network, delta-set-space]
conclusion: cardinality-less-than-c
status: lean
lean: TopologyByExample.DeltaSetSpace.cardinality_lt_continuum
---
## Statement

A [$\Delta$-space](../properties/delta-set-space.md) with a
[countable network](../properties/countable-network.md) has
[cardinality less than $\mathfrak c$](../properties/cardinality-less-than-c.md).

## Proof

Every open set is a union of network members. Hence there are at most
$\mathfrak c$ open sets and at most $\mathfrak c^{\aleph_0}=\mathfrak c$
sequences of open sets. Suppose $|X|\ge\mathfrak c$ and choose a list
$(U^x_n)_{n\in\mathbb N}$ for each $x\in X$ so that every sequence
occurs on the list for at least one $x$.

If $x$ is missing from some $U^x_n$, put $f(x)=1+\min\{n:x\notin U^x_n\}$.
Otherwise put $f(x)=0$. By the
[majorant criterion](delta-set-space-majorants.md) there is a function
$g:X\to\mathbb N$ with $g\ge f$ and closed sublevel sets. Choose $x$
whose list consists of the open sets $\{y:g(y)>n\}$. The first index
at which $x$ is missing is $g(x)$, so $f(x)=g(x)+1$, a contradiction.
$\blacksquare$
