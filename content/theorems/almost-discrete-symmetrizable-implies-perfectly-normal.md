---
name: A space that is almost discrete and symmetrizable is perfectly normal
kind: implication
hypotheses:
- almost-discrete
- symmetrizable
conclusion: perfectly-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T053
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T053 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is almost discrete](../properties/almost-discrete.md) and [is symmetrizable](../properties/symmetrizable.md), then $X$ [is perfectly normal](../properties/perfectly-normal.md).

## Proof

$X$ [is T₁](symmetrizable-implies-t1.md), [is weakly first countable](symmetrizable-implies-weakly-first-countable.md), and [is sequential](weakly-first-countable-implies-sequential.md). It follows that $X$ [is pseudoradial](sequential-implies-pseudoradial.md), [is radial](pseudoradial-almost-discrete-implies-radial.md), and [has countable tightness](sequential-implies-countable-tightness.md).

It follows that $X$ [is Fréchet–Urysohn](radial-countable-tightness-implies-frechet-urysohn.md), [is strongly KC](almost-discrete-t1-implies-strongly-kc.md), and [is KC](strongly-kc-implies-kc-space.md). It follows that $X$ [has unique sequential limits](kc-implies-unique-sequential-limits.md), [is first countable](t1-weakly-first-countable-frechet-urysohn-unique-sequential-limits-implies-first-countable.md), and [is completely metrizable](t1-first-countable-almost-discrete-implies-completely-metrizable.md).

It follows that $X$ [is metrizable](completely-metrizable-implies-metrizable.md). Thus $X$ [is perfectly normal](metrizable-implies-perfectly-normal.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is almost discrete and is not perfectly normal.
* [The metric fan](../spaces/metric-fan/index.md) is almost discrete and is symmetrizable.
* [The two-limit row fan](../spaces/multi-fan/index.md) is not perfectly normal and is symmetrizable.
