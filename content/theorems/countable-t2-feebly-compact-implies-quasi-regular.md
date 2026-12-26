---
name: Countable Hausdorff feebly compact spaces are quasi-regular
kind: implication
hypotheses: [countable, t2, feebly-compact]
conclusion: quasi-regular
status: lean
lean: TopologyByExample.FeeblyCompactSpace.quasiRegular
---
## Statement

Every [countable](../properties/countable.md) [Hausdorff](../properties/t2.md)
[feebly compact](../properties/feebly-compact.md) space is
[quasi-regular](../properties/quasi-regular.md).

## Proof

The [isolated points are dense](countable-hausdorff-feebly-compact-dense-isolated.md).
Their singletons are closed by Hausdorffness, so the
[clopen singleton criterion](dense-clopen-singletons-imply-quasi-regular.md) applies. $\blacksquare$
