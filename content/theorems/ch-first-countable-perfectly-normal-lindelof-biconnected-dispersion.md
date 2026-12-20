---
name: Under CH, first-countable perfectly normal Lindelöf biconnected T₁ spaces have countable dispersion sets
kind: implication
hypotheses: [biconnected, perfectly-normal, lindelof, t1, first-countable]
conclusion: has-countable-dispersion-set
axioms: [ch]
status: lean
lean: TopologyByExample.hasCountableDispersionSet_of_firstCountable_perfectlyNormal_lindelof_biconnected_ch
---
## Statement

Under the [continuum hypothesis](../axioms/ch.md), every
[first-countable](../properties/first-countable.md), [perfectly normal](../properties/perfectly-normal.md),
[Lindelöf](../properties/lindelof.md), [biconnected](../properties/biconnected.md)
[T₁](../properties/t1.md) space has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Let $X$ be such a space. Distinct singletons are disjoint closed sets, so
normality separates them by disjoint open neighbourhoods. Thus $X$ is Hausdorff.
Being first countable and Lindelöf, it has
[at most $\mathfrak{c}$ points](first-countable-lindelof-cardinality.md).
The countable local bases together give a
[base of size at most $\mathfrak{c}$](first-countable-cardinality-at-most-c-implies-weight-at-most-c.md).
Since $X$ is also [hereditarily Lindelöf](lindelof-perfectly-normal-implies-hereditarily-lindelof.md),
the [dispersion theorem for hereditarily Lindelöf biconnected spaces of this weight](ch-biconnected-hereditarily-lindelof-weight-at-most-c-implies-countable-dispersion-set.md)
gives the required set. $\blacksquare$
