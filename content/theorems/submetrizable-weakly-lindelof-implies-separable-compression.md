---
name: Weakly Lindelöf submetrizable spaces have a separable metrizable compression
kind: implication
hypotheses: [submetrizable, weakly-lindelof]
conclusion: separable-compression
status: lean
lean: TopologyByExample.SeparableCompression.of_weaklyLindelof
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[submetrizable](../properties/submetrizable.md) space has a
[separable metrizable compression](../properties/separable-compression.md).

## Proof

Take a coarser metric topology. Each open cover in this topology is
also open in the original topology, so a countable subfamily has dense
union there. The union remains dense in the metric topology. Thus the
metric space is weakly Lindelöf. Since it is also paracompact, it is
[Lindelöf](weakly-lindelof-paracompact-implies-lindelof.md) and hence
[separable](lindelof-metrizable-implies-separable.md). $\blacksquare$
