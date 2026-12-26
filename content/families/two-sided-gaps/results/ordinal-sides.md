---
name: Two closed copies of the first uncountable ordinal
order: 1
status: lean
lean: TopologyByExample.TwoSidedGap.Data.isClosedEmbedding_edge
references:
  - source: bardyla-nyikos-zdomskyy-2025
    locator: 'Lemma 6.1, p. 15 of the preprint'
    note: 'the two closed sets in the nonnormality argument'
---
## Statement

For each $s\in\{0,1\}$ the map $e_s$ is a closed embedding of
[$\omega_1$](../../../spaces/omega-one/index.md) in $X$.

## Proof

The traces of blocks on side $s$ give the intervals $(\beta,\alpha]$.
Together with $\{0\}$ these form a base for the order topology because
[closed initial segments are open](../../../spaces/omega-one/results/closed-initial-segments-open.md).
The complement of the side is open, since blocks on the opposite side avoid
the given side and the remaining points are isolated. $\blacksquare$
