---
name: 'The property $\alpha_3$ at infinity from countable paracompactness and submetacompactness'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.weakly-locally-compact, ~arg1.countably-paracompact, ~arg1.submetacompact, ~arg1.alpha-3, result.alpha-3]
status: lean
lean: TopologyByExample.Alpha.three_onePoint_submeta
lean_proof: "fun w c s a ↦ @TopologyByExample.Alpha.three_onePoint_submeta X t w c s a"
---
## Statement

If $X$ is [weakly locally compact](../properties/weakly-locally-compact.md),
[countably paracompact](../properties/countably-paracompact.md) and
[submetacompact](../properties/submetacompact.md), then
[$\alpha_3$](../properties/alpha-3.md) passes from $X$ to its
[one-point compactification](../operators/one-point-compactification.md).

## Proof

The hypotheses give
[closed compact neighbourhoods](weakly-locally-compact-countably-paracompact-submetacompact-implies-locally-relatively-compact.md).
Every nonconvergent ultrafilter containing a countable set admits a
[countable open cover outside it](submetacompact-countably-paracompact-ultrafilter-cover.md),
since a countable set has size below every measurable cardinal. Apply
the [open cover test at infinity](one-point-countable-open-covers-alpha-3.md).
$\blacksquare$
