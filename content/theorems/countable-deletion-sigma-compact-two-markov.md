---
name: 'The two-cover strategy for countable deletion on σ-compact spaces'
kind: general
status: lean
lean: TopologyByExample.CountableDeletion.two_markov_sigma
concerns:
  properties: [2-markov-menger, sigma-compact]
---
## Statement

If $X$ is [$\sigma$-compact](../properties/sigma-compact.md)
and $|X|\le\aleph_1$, its [countable-deletion refinement](../families/countable-deletions/index.md)
is [2-Markov Menger](../properties/2-markov-menger.md).

## Proof

Write $X=\bigcup_n K_n$ with each $K_n$ compact. Its cardinality
is at most $\aleph_1$, so the countable-deletion refinement of
$K_n$ is [2-Markov Menger](../families/countable-deletions/results/two-markov.md).
The inclusions remain continuous after refinement, since an open
set with countably many deletions restricts to one of the same
form. Apply the [countable union theorem for continuous images](countable-images-menger-games.md). $\blacksquare$
