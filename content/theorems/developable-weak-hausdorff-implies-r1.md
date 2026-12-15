---
name: A space that is developable and weak Hausdorff is R₁
kind: implication
hypotheses:
- developable
- weak-hausdorff
conclusion: r1
status: lean
lean: TopologyByExample.ForbiddenTriples.T132
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T132 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is developable](../properties/developable.md) and [is weak Hausdorff](../properties/weak-hausdorff.md), then $X$ [is R₁](../properties/r1.md).

## Proof

$X$ [is first countable](developable-implies-first-countable.md), [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md), and [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md). It follows that $X$ [is Hausdorff](first-countable-unique-sequential-limits-implies-t2.md).

Thus $X$ [is R₁](t2-implies-r1.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is developable and is not R₁.
* [The circle](../spaces/circle/index.md) is developable and is weak Hausdorff.
* [The cross fan](../spaces/cross-fan/index.md) is not R₁ and is weak Hausdorff.
