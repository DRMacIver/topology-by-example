---
name: Adapted extensions of zero-dimensional spaces with complete developments and without local compactness
family: escaping-trace-extensions
hypothesis: [hausdorff, completely-regular, zero, nonlocal, countably-paracompact, noncompact, complete, adapted, real-size]
order: 3
witness:
  X: ℕ → ℕ
  M: TopologyByExample.EscapingTraces.standard (ℕ → ℕ)
witness_proofs:
  hausdorff: 'by infer_instance'
  completely-regular: 'by infer_instance'
  zero: 'TopologyByExample.EscapingTraces.baire_zero'
  nonlocal: 'TopologyByExample.BaireSpace.not_weaklyLocallyCompactSpace'
  countably-paracompact: 'TopologyByExample.EscapingTraces.metric_covering'
  noncompact: 'TopologyByExample.EscapingTraces.baire_not_countably_compact'
  complete: 'TopologyByExample.EscapingTraces.complete_baire'
  adapted: 'TopologyByExample.EscapingTraces.standard_adapted (ℕ → ℕ)'
  real-size: 'TopologyByExample.EscapingTraces.baire_size'
example: 'Baire space'
example_name: 'an adapted extension of Baire space'
construction: base
lean:
  module: TopologyByExample.Spaces.EscapingTraceWitnesses
forms:
  subject: an adapted extension of a zero-dimensional space without local compactness
---
## Definition

Take an adapted [trace extension with escaping ultrafilters](../../families/escaping-trace-extensions/index.md)
of a zero-dimensional Tychonoff space $X$ of size $\mathfrak c$
admitting a [complete development](../../theorems/escaping-trace-ultrafilter.md).
Require $X$ to be countably paracompact, neither weakly locally
compact nor countably compact.

For example, take [Baire space](../baire-space/index.md)
$\mathbb N^{\mathbb N}$. It has a countable clopen base of cylinders
fixing finite initial segments. Each cylinder projects onto an
infinite discrete set at every unrestricted coordinate, so no compact
set contains a cylinder. The first coordinate alone rules out
countable compactness. A compatible complete metric gives a
[complete development](../../theorems/escaping-trace-metric.md) and
[paracompactness](../../theorems/metrizable-implies-paracompact.md).
Use the [countable base construction](../../theorems/escaping-trace-second.md).

## Description

The extension is [zero-dimensional](../../families/escaping-trace-extensions/values/zero-dimensional.md),
[pseudocompact](../../families/escaping-trace-extensions/values/pseudocompact.md)
and [Moore](../../families/escaping-trace-extensions/values/moore-space.md).
It [fails weak local compactness](../../families/escaping-trace-extensions/values/not-weakly-locally-compact.md).
