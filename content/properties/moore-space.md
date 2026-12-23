---
name: Moore space
role: secondary
cross_ids:
  pi-base: P000113
lean: TopologyByExample.Develop.Moore X
lean_invariant: TopologyByExample.Develop.moore_iff
forms:
  adjective: Moore
  predicate: is a Moore space
  negation: is not a Moore space
  plural: are Moore spaces
  plural_negation: are not Moore spaces
---
## Definition

A **Moore space** is a [regular Hausdorff](regular-hausdorff.md) space
that is [developable](developable.md).

## Motivation

Moore spaces are the [regular Hausdorff](../theorems/moore-space-implies-regular-hausdorff.md) spaces with a [development](../theorems/moore-space-implies-developable.md), a sequence of open covers that shrinks to a neighbourhood base at every point. They are close to [metrizable](metrizable.md) spaces, and the difference is a matter of separation: every [collectionwise normal Moore space is metrizable](../theorems/bing-collectionwise-normal-moore-metrization.md). The [Niemytzki plane](../spaces/niemytzki-plane/index.md) is a Moore space that is not metrizable, and not even normal.
