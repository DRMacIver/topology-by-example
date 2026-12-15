---
name: A space that is almost discrete and symmetrizable is a $W$-space
kind: implication
hypotheses:
- almost-discrete
- symmetrizable
conclusion: w-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T113
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T113 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is almost discrete](../properties/almost-discrete.md) and [is symmetrizable](../properties/symmetrizable.md), then $X$ [is a $W$-space](../properties/w-space.md).

## Proof

$X$ [is T₁](symmetrizable-implies-t1.md), [is weakly first countable](symmetrizable-implies-weakly-first-countable.md), and [is sequential](weakly-first-countable-implies-sequential.md). It follows that $X$ [is pseudoradial](sequential-implies-pseudoradial.md), [is radial](pseudoradial-almost-discrete-implies-radial.md), and [has countable tightness](sequential-implies-countable-tightness.md).

It follows that $X$ [is Fréchet–Urysohn](radial-countable-tightness-implies-frechet-urysohn.md), [is strongly KC](almost-discrete-t1-implies-strongly-kc.md), and [is KC](strongly-kc-implies-kc-space.md). It follows that $X$ [has unique sequential limits](kc-implies-unique-sequential-limits.md) and [is first countable](t1-weakly-first-countable-frechet-urysohn-unique-sequential-limits-implies-first-countable.md).

Thus $X$ [is a $W$-space](first-countable-implies-w-space.md). $\blacksquare$

## Examples

* [The metric fan](../spaces/metric-fan/index.md) is almost discrete and is symmetrizable.
* [Appert space](../spaces/appert-space/index.md) is almost discrete and is not a $W$-space.
* [Arens space](../spaces/arens-space/index.md) is symmetrizable and is not a $W$-space.
