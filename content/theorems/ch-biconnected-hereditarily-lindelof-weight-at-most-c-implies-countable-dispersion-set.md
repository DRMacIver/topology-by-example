---
name: Under CH, hereditarily Lindelöf biconnected spaces of weight at most continuum have countable dispersion sets
kind: implication
hypotheses: [biconnected, hereditarily-lindelof, weight-at-most-c]
conclusion: has-countable-dispersion-set
axioms: [ch]
status: lean
lean: TopologyByExample.hasCountableDispersionSet_of_hereditarilyLindelof_biconnected_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every
[biconnected](../properties/biconnected.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space of
[weight at most continuum](../properties/weight-at-most-c.md)
has a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

The [second-countable case](ch-second-countable-biconnected-implies-countable-dispersion-set.md)
uses second countability in two places. Both arguments work here.

First, any union of open sets is Lindelöf, so countably many of them have
the same union. Applying this to the complements of the closures of the
nondegenerate components after countable deletions gives the same choice
of a component with minimal closure.

Second, every open set is a countable union of basic open sets. Taking a
basis of size at most $\mathfrak c$ gives at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ open sets. The argument with pairs of
open sets therefore still produces two disjoint nondegenerate connected
sets if no countable dispersion set exists. $\blacksquare$
