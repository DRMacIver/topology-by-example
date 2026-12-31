---
name: 'The property $\alpha_3$ at infinity in countably paracompact $\Delta$-spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.countably-paracompact, ~arg1.weakly-locally-compact, ~arg1.delta-set-space, ~arg1.alpha-3, result.alpha-3]
status: lean
lean: TopologyByExample.Alpha.three_onePoint_delta
lean_proof: "fun c w d a ↦ @TopologyByExample.Alpha.three_onePoint_delta X t c w d a"
---
## Statement

For a [weakly locally compact](../properties/weakly-locally-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
[$\Delta$-space](../properties/delta-set-space.md) $X$,
[$\alpha_3$](../properties/alpha-3.md) passes from $X$ to its
[one-point compactification](../operators/one-point-compactification.md).

## Proof

Each point has a [closed compact neighbourhood](weakly-locally-compact-countably-paracompact-delta-implies-locally-relatively-compact.md).
Each nonconvergent ultrafilter containing a countable set admits a
[countable open cover outside it](countably-paracompact-delta-ultrafilter-cover.md)
since countable sets have size below every measurable cardinal.
Apply the [open cover test at infinity](one-point-countable-open-covers-alpha-3.md).
$\blacksquare$
