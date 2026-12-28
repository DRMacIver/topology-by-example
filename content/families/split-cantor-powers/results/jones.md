---
name: 'A necessary condition for hereditary normality'
when: [two, countable]
status: lean
lean: TopologyByExample.SplitPower.SplitSet.jones
order: 18
---
## Statement

For countable $I$ with $|I|\geq 2$, complete normality of $X^I$
implies $2^{|Y|}=\mathfrak c$.

## Proof

The power is [separable](separability.md). Apply
[Jones’s inequality](../../../theorems/jones-lemma-completely-normal-separable.md)
to the [discrete set of split pairs](pairs.md), giving
$2^{|Y|}\leq\mathfrak c$. The reverse inequality holds because
$Y$ is infinite. $\blacksquare$
