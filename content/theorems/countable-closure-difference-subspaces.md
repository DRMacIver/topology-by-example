---
name: Hereditary separation from countable closure differences
kind: general
concerns: {properties: [countably-paracompact, ultranormal, zero-dimensional, countable-extent]}
status: lean
lean: TopologyByExample.UltrafilterRows.AlmostClosure.subspaces
---
## Statement

Let $e:X\to Y$ be a continuous injection between
[zero-dimensional](../properties/zero-dimensional.md) spaces with
$Y$ second countable. If $e$ has
[countable closure differences](countable-closure-difference.md),
every subspace of $X$ is [ultranormal](../properties/ultranormal.md)
and [countably paracompact](../properties/countably-paracompact.md).

## Proof

For a subspace $S$, the coordinate space $e[S]$ is still second
countable and zero-dimensional. The restricted map has the
[common closure property](countable-closure-difference-common.md).
Now apply the [ultranormality](common-closure-ultranormal.md) and
[countable paracompactness](common-closure-countably-paracompact.md)
criteria. $\blacksquare$
