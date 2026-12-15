---
name: A space that is Corson compact and weakly first countable is well-based
kind: implication
hypotheses:
- corson-compact
- weakly-first-countable
conclusion: well-based
status: lean
lean: TopologyByExample.ForbiddenTriples.T095
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T095 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is Corson compact](../properties/corson-compact.md) and [is weakly first countable](../properties/weakly-first-countable.md), then $X$ [is well-based](../properties/well-based.md).

## Proof

$X$ [is Hausdorff](corson-compact-implies-t2.md), [is T₁](t2-implies-t1.md), and [is Fréchet–Urysohn](corson-compact-implies-frechet-urysohn.md). It follows that $X$ [is KC](t2-implies-kc.md), [has unique sequential limits](kc-implies-unique-sequential-limits.md), and [is first countable](t1-weakly-first-countable-frechet-urysohn-unique-sequential-limits-implies-first-countable.md).

Thus $X$ [is well-based](first-countable-implies-well-based.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Corson compact and is weakly first countable.
* [The Fort space of cardinality $2^{\mathfrak{c}}$](../spaces/fort-two-to-c/index.md) is Corson compact and is not well-based.
* [Arens space](../spaces/arens-space/index.md) is weakly first countable and is not well-based.
