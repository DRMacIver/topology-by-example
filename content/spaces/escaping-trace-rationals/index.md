---
name: Adapted extensions of developable spaces with no complete development
family: escaping-trace-extensions
hypothesis: [hausdorff, completely-regular, zero, nonlocal, countably-paracompact, noncompact, developable, incomplete, adapted]
order: 4
witness:
  X: ℚ
  M: TopologyByExample.EscapingTraces.standard ℚ
witness_proofs:
  hausdorff: 'by infer_instance'
  completely-regular: 'by infer_instance'
  zero: 'TopologyByExample.EscapingTraces.rat_zero'
  nonlocal: 'TopologyByExample.Rationals.not_weaklyLocallyCompactSpace'
  countably-paracompact: 'TopologyByExample.EscapingTraces.metric_covering'
  noncompact: 'TopologyByExample.EscapingTraces.rat_not_countably_compact'
  developable: 'TopologyByExample.Develop.metric'
  incomplete: 'TopologyByExample.EscapingTraces.incomplete_rat'
  adapted: 'TopologyByExample.EscapingTraces.standard_adapted ℚ'
example: 'the rational line'
example_name: 'an adapted extension of the rational line'
construction: base
lean:
  module: TopologyByExample.Spaces.EscapingTraceWitnesses
forms:
  subject: an adapted extension of a developable space with no complete development
---
## Definition

Take an adapted [trace extension with escaping ultrafilters](../../families/escaping-trace-extensions/index.md)
of a zero-dimensional Tychonoff space $X$ which is developable but
admits no [complete development](../../theorems/escaping-trace-ultrafilter.md).
Require $X$ to be countably paracompact, neither weakly locally
compact nor countably compact.

For example, take the [rationals](../rationals/index.md).
This countable [metrizable space](../rationals/metrizable.md)
is [zero-dimensional](../../theorems/countable-completely-regular-implies-zero-dimensional.md)
and [paracompact](../../theorems/metrizable-implies-paracompact.md).
It has [no compact neighbourhood at some point](../rationals/weakly-locally-compact.md),
so it is noncompact and, being countable, cannot be countably compact.
Balls of radius $1/(n+1)$ at level $n$ give a development.
Since it is countable with [no isolated points](../rationals/has-isolated-point.md),
it is not Baire, ruling out a [complete development](../../theorems/escaping-trace-complete-baire.md).
Use the [countable base construction](../../theorems/escaping-trace-second.md).

## Description

The extension is [Baire](../../families/escaping-trace-extensions/values/baire.md)
and [quasi-developable](../../families/escaping-trace-extensions/results/adapted-quasi.md),
yet [not developable](../../families/escaping-trace-extensions/values/not-developable.md).
It is [countably metacompact](../../families/escaping-trace-extensions/values/countably-metacompact.md)
and has [a closed set that is not a $G_\delta$](../../families/escaping-trace-extensions/values/gdelta-space.md).
