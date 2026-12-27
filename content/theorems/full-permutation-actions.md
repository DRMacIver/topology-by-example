---
name: 'All permutations on an infinite subset force uncountably many homeomorphisms'
kind: general
concerns:
  properties: [countable-homeomorphism-group]
status: lean
lean: TopologyByExample.FullPermutationActions.not_countable
---
## Statement

Let $I$ be an infinite set and $(p_i)_{i\in I}$ a family of distinct
points of $X$. Suppose that for every permutation $\sigma$ of $I$
there is a homeomorphism $h$ of $X$ with $h(p_i)=p_{\sigma(i)}$
for all $i$. Then the [homeomorphism group](../properties/countable-homeomorphism-group.md)
of $X$ is uncountable.

## Proof

Choose countably many disjoint pairs of indices. For every subfamily
swap just those pairs and choose a homeomorphism inducing this
permutation. Distinct subfamilies give distinct values at some $p_i$,
so the homeomorphisms are all distinct. $\blacksquare$
