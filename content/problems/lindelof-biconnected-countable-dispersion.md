---
name: Countable dispersion sets in Lindelöf biconnected spaces
origin: here
literature_search: 'We checked results on biconnected spaces, countable dispersion sets, and bridge-tree constructions, without finding a ZFC example of a regular Lindelöf biconnected space without a countable dispersion set or a theorem ruling one out.'
status: open
axioms: [ch]
properties: [regular, t1, lindelof, biconnected, has-countable-dispersion-set]
combinations:
  - [regular, t1, lindelof, biconnected, ~has-countable-dispersion-set]
---
## Statement

Does every [regular](../properties/regular.md) [T₁](../properties/t1.md) [Lindelöf](../properties/lindelof.md) [biconnected](../properties/biconnected.md) space have a [countable dispersion set](../properties/has-countable-dispersion-set.md)?

## What is known

Under the [continuum hypothesis](../axioms/ch.md), every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) biconnected space of [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md) [has a countable dispersion set](../theorems/ch-biconnected-hereditarily-lindelof-weight-at-most-c-implies-countable-dispersion-set.md). Since every regular Lindelöf [perfectly normal](../properties/perfectly-normal.md) space is [hereditarily Lindelöf](../theorems/lindelof-perfectly-normal-implies-hereditarily-lindelof.md), this rules out all separable and all first-countable perfectly normal counterexamples under the continuum hypothesis; any remaining perfectly normal counterexample under the continuum hypothesis would have to be a nonseparable regular hereditarily Lindelöf space of weight strictly greater than $\mathfrak{c}$.

Without the Lindelöf hypothesis, the [uniform ultrafilter bridge tree](../spaces/uniform-bridge-tree/index.md) and the [fan bridge tree](../spaces/fan-bridge-tree/index.md) are regular T₁ biconnected spaces with no countable dispersion set, built using an uncountable closed discrete set of apexes. Conversely, the [thin ultrafilter bridge tree](../spaces/thin-bridge-tree/index.md) and its [bridge products](../operators/thin-bridge-product.md) are regular T₁ Lindelöf biconnected spaces without a dispersion point, but their apex sets are countable and form countable dispersion sets. Attempting to replace the discrete apex set of a uniform bridge tree by a compact or Lindelöf space such as a one-point compactification or one-point Lindelöfication either creates clopen slices separating the apexes or causes neighbourhoods of the ultrafilter port and the compactification point to collide.

## Combinations decided

This question decides whether the following combination of properties is realised by a topological space in ZFC:

* [regular](../properties/regular.md), [T₁](../properties/t1.md), [Lindelöf](../properties/lindelof.md), [biconnected](../properties/biconnected.md), and [not having a countable dispersion set](../properties/has-countable-dispersion-set.md).
