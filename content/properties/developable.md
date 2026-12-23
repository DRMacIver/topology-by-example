---
name: Developable
role: secondary
cross_ids:
  pi-base: P000110
lean: TopologyByExample.Develop.Developable X
lean_invariant: TopologyByExample.Develop.dev_iff
forms:
  adjective: developable
  predicate: is developable
  negation: is not developable
  plural: are developable
  plural_negation: are not developable
---
## Definition

The *star* of $x$ in a cover $\mathcal U$ is the union of the members
of $\mathcal U$ containing $x$. A space is **developable** if it has a
*development*, a sequence of open covers in which the stars of each
point form a neighbourhood base at that point.

One can retain just one chosen cover member about each point at each
level, since this only shrinks the stars while keeping them open
neighbourhoods.

## Motivation

A development is a sequence of open covers whose stars at each point form a neighbourhood base there, as the covers by balls of radius $1/n$ do in a [metrizable](../theorems/metrizable-implies-developable.md) space. Every developable space is [first countable](../theorems/developable-implies-first-countable.md). The [regular Hausdorff developable spaces](../theorems/regular-hausdorff-developable-implies-moore-space.md) are the [Moore spaces](moore-space.md). The [Niemytzki plane](../spaces/niemytzki-plane/index.md) is developable but not metrizable.
