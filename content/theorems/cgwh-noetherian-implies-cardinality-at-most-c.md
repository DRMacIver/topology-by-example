---
name: A space that is CGWH and Noetherian has cardinality at most $\mathfrak{c}$
kind: implication
hypotheses:
- cgwh
- noetherian
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T418
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T418 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is CGWH](../properties/cgwh.md) and [is Noetherian](../properties/noetherian.md), then $X$ [has cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

$X$ [is weak Hausdorff](cgwh-implies-weak-hausdorff.md), [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md). It follows that $X$ [is finite](noetherian-unique-sequential-limits-implies-finite.md), [is second countable](finite-implies-second-countable.md), and [is T₁](weak-hausdorff-implies-t1.md).

It follows that $X$ [is T₀](t1-implies-t0.md). Thus $X$ [has cardinality at most $\mathfrak{c}$](second-countable-t0-implies-cardinality-at-most-c.md). $\blacksquare$

## Examples

* [The Fort space of cardinality $2^{\mathfrak{c}}$](../spaces/fort-two-to-c/index.md) does not have cardinality at most $\mathfrak{c}$ and is CGWH.
* [Indiscrete double power set of the reals](../spaces/indiscrete-supercontinuum/index.md) does not have cardinality at most $\mathfrak{c}$ and is Noetherian.
* [The empty space](../spaces/empty-space/index.md) is CGWH and is Noetherian.
