---
name: A space that is almost discrete and symmetrizable is radial
kind: implication
hypotheses:
- almost-discrete
- symmetrizable
conclusion: radial
status: lean
lean: TopologyByExample.ForbiddenTriples.T701
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T701 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is almost discrete](../properties/almost-discrete.md) and [is symmetrizable](../properties/symmetrizable.md), then $X$ [is radial](../properties/radial.md).

## Proof

$X$ [is weakly first countable](symmetrizable-implies-weakly-first-countable.md), [is sequential](weakly-first-countable-implies-sequential.md), and [is pseudoradial](sequential-implies-pseudoradial.md). Thus $X$ [is radial](pseudoradial-almost-discrete-implies-radial.md). $\blacksquare$

## Examples

* [Appert space](../spaces/appert-space/index.md) is almost discrete and is not radial.
* [The metric fan](../spaces/metric-fan/index.md) is almost discrete and is symmetrizable.
* [Arens space](../spaces/arens-space/index.md) is not radial and is symmetrizable.
