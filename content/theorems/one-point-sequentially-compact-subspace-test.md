---
name: 'Testing sequential compactness of a one-point compactification'
kind: general
concerns:
  properties: [compact, sequentially-compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.seqCompact_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ of any space $X$ is [sequentially compact](../properties/sequentially-compact.md)
if and only if every closed [compact](../properties/compact.md) subspace
of $X$ is sequentially compact.

## Proof

Every closed compact subset of $X$ is closed in $X^*$, which proves
necessity. Conversely a sequence in $X^*$ either converges to $\infty$
or has infinitely many terms outside some neighbourhood of $\infty$.
In the latter case those terms lie in a closed compact subset of $X$,
so they have a convergent subsequence. $\blacksquare$
