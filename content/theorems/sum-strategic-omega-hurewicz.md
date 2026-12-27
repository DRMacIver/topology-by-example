---
name: A strategically Menger summand preserves the Hurewicz property in all finite powers
kind: transfer
operator: sum
clauses:
  - [~arg1.omega-hurewicz, ~arg2.strategically-menger, result.omega-hurewicz]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.sum_strategic
---
## Statement

If $X$ has [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md) and
$Y$ is [strategically Menger](../properties/strategically-menger.md), then the
[sum](../operators/sum.md) $X\sqcup Y$ has the Hurewicz property in all finite powers.
The same holds with the summands exchanged.

## Proof

The space $X$ is [ω-Menger](omega-hurewicz-implies-omega-menger.md)
and hence ω-Lindelöf. It also has
[groupable ω-subcovers](hurewicz-powers-groupable.md).
Both [ω-Menger selection](sum-strategic-omega-selection.md) and
[groupable ω-subcovers](sum-strategic-groupable.md) pass to the sum.
Together these [give the conclusion](groupable-omega-menger-implies-omega-hurewicz.md). $\blacksquare$
