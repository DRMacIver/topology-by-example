---
name: A space that is second countable and weak Hausdorff is R₁
kind: implication
hypotheses:
- second-countable
- weak-hausdorff
conclusion: r1
status: lean
lean: TopologyByExample.ForbiddenTriples.T332
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T332 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is second countable](../properties/second-countable.md) and [is weak Hausdorff](../properties/weak-hausdorff.md), then $X$ [is R₁](../properties/r1.md).

## Proof

$X$ [is first countable](second-countable-implies-first-countable.md), [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md). It follows that $X$ [is Hausdorff](first-countable-unique-sequential-limits-implies-t2.md).

Thus $X$ [is R₁](t2-implies-r1.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is not R₁ and is second countable.
* [The cross fan](../spaces/cross-fan/index.md) is not R₁ and is weak Hausdorff.
* [The circle](../spaces/circle/index.md) is second countable and is weak Hausdorff.
