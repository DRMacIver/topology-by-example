---
name: 'Using sequential compactness of ordinary compact sets to control rows at infinity'
kind: general
concerns:
  properties: [compact, sequentially-compact, unique-sequential-limits, alpha-1]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.avoids_of_seqCompact
---
## Statement

Suppose the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ has [unique sequential limits](../properties/unique-sequential-limits.md).
If every [compact](../properties/compact.md) subset of $X$ is
[sequentially compact](../properties/sequentially-compact.md), then
each countably infinite set converging to $\infty$ meets every compact
subset of $X$ in finitely many points. Thus these rows satisfy the
[compact-finiteness test](one-point-alpha-compact-finite-test.md) used
in selecting an [$\alpha_1$](../properties/alpha-1.md) amalgamation.

## Proof

If a row meets a sequentially compact subset of $X$ infinitely,
choose a sequence of distinct points of the intersection. It converges
to $\infty$, since every neighbourhood there misses only finitely many
points of the row. A subsequence converges also to an ordinary point
by sequential compactness, contradicting uniqueness of sequential
limits in $X^*$. $\blacksquare$
