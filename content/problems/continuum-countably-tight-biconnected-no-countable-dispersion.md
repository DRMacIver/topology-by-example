---
name: Countably tight biconnected spaces of cardinality continuum without countable dispersion sets
origin: here
literature_search: 'We checked bridge-tree and measurable-cube constructions of metrizable and sequential biconnected spaces without countable dispersion sets, without finding a ZFC construction of cardinality continuum or an exclusion under the continuum hypothesis.'
status: open
axioms: [continuum-power-aleph-one]
properties: [regular, t1, biconnected, has-countable-dispersion-set, countable-tightness, cardinality-c]
combinations:
  - [regular, t1, biconnected, ~has-countable-dispersion-set, countable-tightness, cardinality-c]
---
## Statement

Can one construct in ZFC a [regular](../properties/regular.md) [T₁](../properties/t1.md) [countably tight](../properties/countable-tightness.md) [biconnected](../properties/biconnected.md) space of [cardinality $\mathfrak{c}$](../properties/cardinality-c.md) that has [no countable dispersion set](../properties/has-countable-dispersion-set.md)?

## What is known

Assuming [$2^{\aleph_1} = \mathfrak{c}$](../axioms/continuum-power-aleph-one.md), the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md) is metrizable (hence regular, T₁, and countably tight), biconnected, has no countable dispersion set, and has cardinality $2^{\aleph_1} = \mathfrak{c}$. Consequently no ZFC theorem can exclude such a space.

In ZFC, dropping countable tightness yields the [uniform ultrafilter bridge tree](../spaces/uniform-bridge-tree/index.md), which achieves cardinality $\mathfrak{c}$ using a single countably incomplete uniform ultrafilter on $\omega_1 \times \mathbb{N}$ at every vertex, forcing uncountable tightness. Conversely, allowing cardinality $2^{\mathfrak{c}}$ yields countably tight, sequential, Fréchet–Urysohn, and metrizable examples in ZFC via the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md), whose measurable-support cube inside $2^{\mathcal{P}(\omega_1 \times \mathbb{N})}$ has cardinality $2^{\aleph_1}$. Under the continuum hypothesis $\mathfrak{c} = \aleph_1$, a space of cardinality $\mathfrak{c}$ has cardinality $\aleph_1 < 2^{\aleph_1}$, so this cube construction no longer fits inside cardinality $\mathfrak{c}$.

## Combinations decided

This question decides whether the following combination of properties is realised by a topological space in ZFC:

* [regular](../properties/regular.md), [T₁](../properties/t1.md), [biconnected](../properties/biconnected.md), [countably tight](../properties/countable-tightness.md), of [cardinality $\mathfrak{c}$](../properties/cardinality-c.md), and [not having a countable dispersion set](../properties/has-countable-dispersion-set.md).
