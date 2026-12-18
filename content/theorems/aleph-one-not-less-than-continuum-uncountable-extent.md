---
name: Uncountable extent in a space of size ℵ₁ at least as large as the continuum
kind: implication
hypotheses: [cardinality-aleph-one, ~cardinality-less-than-c, ~countable-extent]
conclusion: closed-discrete-continuum
status: lean
lean: TopologyByExample.closedDiscreteContinuum_of_not_countableExtent_of_alephOne
---
## Statement

If $|X|=\aleph_1$, $|X|\ge\mathfrak c$ and $X$ fails to have
[countable extent](../properties/countable-extent.md), then $X$ has a
[closed discrete set of size continuum](../properties/closed-discrete-continuum.md).

## Proof

The size assumptions imply $\mathfrak c\le\aleph_1$. The reverse inequality
holds by uncountability of the reals. Hence the
[continuum hypothesis applies](ch-uncountable-extent-implies-closed-discrete-continuum.md).
$\blacksquare$
