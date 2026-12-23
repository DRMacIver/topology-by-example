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

The $LC$ condition—often called weak local contractibility—requires every neighbourhood of a point to contain a smaller neighbourhood that contracts to a point inside the larger one. It is weaker than [local contractibility](locally-contractible.md) (where the contraction must stay inside the smaller neighbourhood) yet still implies [$LC^1$](lc-one.md) and [local path connectedness](locally-path-connected.md). The property arises in homotopy theory and the study of absolute neighbourhood retracts, where local deformability into a surrounding neighbourhood is often sufficient.
