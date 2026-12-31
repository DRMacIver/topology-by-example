---
name: 'Preserving $\alpha_3$ at infinity over a countably paracompact nodec space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.countably-paracompact, ~arg1.weakly-locally-compact, ~arg1.nodec, ~arg1.alpha-3, result.alpha-3]
status: lean
lean: TopologyByExample.Alpha.three_onePoint_nodec
lean_proof: "fun c w d a ↦ @TopologyByExample.Alpha.three_onePoint_nodec X t c w d a"
---
## Statement

If $X$ is [countably paracompact](../properties/countably-paracompact.md),
[weakly locally compact](../properties/weakly-locally-compact.md)
and [nodec](../properties/nodec.md), then [$\alpha_3$](../properties/alpha-3.md)
passes from $X$ to its [one-point compactification](../operators/one-point-compactification.md).

## Proof

The hypotheses give [local relative compactness](weakly-locally-compact-countably-paracompact-nodec-implies-locally-relatively-compact.md).
Each nonconvergent ultrafilter containing a countable set admits
[a countable open cover outside it](countably-paracompact-nodec-ultrafilter-cover.md),
since countable sets lie below every measurable cardinal. Apply
the [open cover test for $\alpha_3$](one-point-countable-open-covers-alpha-3.md).
$\blacksquare$
