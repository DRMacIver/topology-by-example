---
name: $LC$
role: secondary
cross_ids:
  pi-base: P000225
lean: LocallyContractibleSpace (X)
lean_invariant: TopologyByExample.LocalHomotopy.lc_iff
forms:
  adjective: $LC$
  predicate: is $LC$
  negation: is not $LC$
  plural: are $LC$
  plural_negation: are not $LC$
---
## Definition

A space $X$ is **$LC$** if for every point $x$ and every neighbourhood
$U$ of $x$ there is a neighbourhood $V$ of $x$ contained in $U$ such
that the inclusion $V \hookrightarrow U$ is homotopic in $U$ to a constant map.
The contraction may leave $V$.

## Motivation

In a [locally contractible](../theorems/locally-contractible-implies-lc.md) space each point has arbitrarily small neighbourhoods that are contractible in themselves. The $LC$ condition asks only that small neighbourhoods can be contracted inside larger ones. It implies the corresponding condition for paths and loops, [$LC^1$](../theorems/lc-implies-lc-one.md), and in particular [local path connectedness](../theorems/lc-implies-locally-path-connected.md). It is stronger than being [semilocally contractible](../theorems/lc-implies-semilocally-contractible.md), where the contraction may use the whole space, as the [comb space](../spaces/comb-space/index.md) shows.
