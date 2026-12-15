---
name: A space that embeds in a topological $W$-group and is symmetrizable is well-based
kind: implication
hypotheses:
- embeds-in-w-group
- symmetrizable
conclusion: well-based
status: lean
lean: TopologyByExample.ForbiddenTriples.T551
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T551 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [embeds in a topological $W$-group](../properties/embeds-in-w-group.md) and [is symmetrizable](../properties/symmetrizable.md), then $X$ [is well-based](../properties/well-based.md).

## Proof

$X$ [is T₁](symmetrizable-implies-t1.md), [is weakly first countable](symmetrizable-implies-weakly-first-countable.md), and [is a $W$-space](embeds-in-w-group-implies-w-space.md). It follows that $X$ [is Fréchet–Urysohn](w-space-implies-frechet-urysohn.md), [is completely regular](embeds-in-w-group-implies-completely-regular.md), and [is regular](completely-regular-implies-regular.md).

It follows that $X$ [is R₁](regular-implies-r1.md), [is T₀](t1-implies-t0.md), and [is Hausdorff](r1-t0-implies-t2.md). It follows that $X$ [is KC](t2-implies-kc.md), [has unique sequential limits](kc-implies-unique-sequential-limits.md), and [is first countable](t1-weakly-first-countable-frechet-urysohn-unique-sequential-limits-implies-first-countable.md).

Thus $X$ [is well-based](first-countable-implies-well-based.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) embeds in a topological $W$-group and is symmetrizable.
* [The Thomas plank](../spaces/thomas-plank/index.md) embeds in a topological $W$-group and is not well-based.
* [Arens space](../spaces/arens-space/index.md) is symmetrizable and is not well-based.
