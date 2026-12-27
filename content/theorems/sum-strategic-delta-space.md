---
name: A strategically Rothberger summand preserves the Gerlits–Nagy δ property
kind: transfer
operator: sum
clauses:
  - [~arg1.delta-space, ~arg2.strategically-rothberger, result.delta-space]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.sum_strategic
---
## Statement

If $X$ has [the Gerlits–Nagy δ property](../properties/delta-space.md) and
$Y$ is [strategically Rothberger](../properties/strategically-rothberger.md), then the
[sum](../operators/sum.md) $X\sqcup Y$ has the Gerlits–Nagy δ property.
The same holds with the summands exchanged.

## Proof

The δ property [implies ω-Lindelöfness](gerlits-nagy-delta-omega-lindelof.md).
Given an open $\omega$-cover $\mathcal U$ of the sum, use the
[countable test on the strategic summand](omega-cover-strategic-summand-test.md).
The smaller sum has [the δ property](sum-countable-delta-space.md).

Let $\mathcal L$ contain $\mathcal U$ and be closed under lower limits.
Consider all subsets $V$ of the smaller sum whose preimages under the test
map are contained in members of $\mathcal L$. They include the test cover
and are closed under lower limits, since preimages commute with lower
limits and lower limits preserve inclusion term by term. Thus they include
the whole smaller sum, giving $X\sqcup Y\in\mathcal L$. $\blacksquare$
