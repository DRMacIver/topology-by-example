---
name: A space with a closed discrete subset of cardinality $\mathfrak{c}$ does not have countable extent
kind: implication
hypotheses: [closed-discrete-continuum]
conclusion: ~countable-extent
status: lean
lean: TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le
cross_ids:
  pi-base: [T000833]
---
## Statement

A space that
[has a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md)
does not have [countable extent](../properties/countable-extent.md).

## Proof

Let $D$ be a closed discrete subset of $X$ of cardinality at least $\mathfrak{c}$. Then $D$ is
uncountable, since $\mathfrak{c} > \aleph_0$. It has no accumulation point: a point outside $D$
has the neighbourhood $X \setminus D$, which misses $D$, and a point $d \in D$ has a
neighbourhood meeting $D$ only in $d$. So $X$ has an uncountable subset without an accumulation
point. $\blacksquare$
