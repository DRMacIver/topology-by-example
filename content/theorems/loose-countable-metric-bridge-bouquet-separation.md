---
name: Separation and covering properties of loose countable metric bridge bouquets
kind: transfer
operator: loose-countable-metric-bridge-bouquet
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.t2, result.t2]
  - [~arg1.t2, ~arg1.paracompact, result.normal]
  - [~arg1.t2, ~arg1.paracompact, result.paracompact]
  - [~arg1.completely-normal, result.completely-normal]
  - [~result.completely-normal, arg1.completely-normal]
  - [~arg1.perfectly-normal, result.perfectly-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
  - [~result.metrizable, arg1.metrizable]
status: lean
lean: TopologyByExample.MetricBridge.sharpPlain_para
lean_proof: "⟨fun _ ↦ TopologyByExample.MetricBridge.sharpPlain_t1 true X, fun _ ↦ TopologyByExample.MetricBridge.sharpPlain_t2 true X, fun _ _ ↦ TopologyByExample.MetricBridge.sharpPlain_normal true X, fun _ _ ↦ TopologyByExample.MetricBridge.sharpPlain_para true X, (TopologyByExample.MetricBridge.sharpPlain_complete true X).mp, (TopologyByExample.MetricBridge.sharpPlain_complete true X).mpr, (TopologyByExample.MetricBridge.sharpPlain_perfect true X).mp, (TopologyByExample.MetricBridge.sharpPlain_perfect true X).mpr, fun hm ↦ by_contra fun hn ↦ TopologyByExample.MetricBridge.sharpPlain_notMetrizable true X hn hm⟩"
---
## Statement

The [loose countable metric bridge bouquet](../operators/loose-countable-metric-bridge-bouquet.md) preserves $T_1$ and $T_2$, takes paracompact Hausdorff
spaces to normal paracompact spaces, preserves and reflects both complete normality and perfect
normality, and reflects metrizability.

## Proof

The apexes of the model form a closed discrete subset of a first-countable perfectly normal
paracompact space, so they admit a discrete expansion by regular open neighbourhoods.
Locally finite open refinements on $X$ extend via product collars around the distinguished apex,
shrunk tube or star neighbourhoods cover the remaining apexes discretely, and precise refinements
cover the complementary open copies. Complete normality and perfect normality lift similarly from $X$
and the model, while $X$ embeds as a closed subspace via the spine, reflecting complete normality,
perfect normality, and metrizability. $\blacksquare$
