---
name: 'The property $\alpha_3$ at infinity in countably paracompact $\sigma$-discrete spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.countably-paracompact, ~arg1.weakly-locally-compact, ~arg1.sigma-discrete, ~arg1.alpha-3, result.alpha-3]
status: lean
lean: TopologyByExample.Alpha.three_onePoint_sigma
lean_proof: "fun c w d a ↦ @TopologyByExample.Alpha.three_onePoint_sigma X t c w d a"
---
## Statement

For a [weakly locally compact](../properties/weakly-locally-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
[$\sigma$-discrete](../properties/sigma-discrete.md) space $X$,
[$\alpha_3$](../properties/alpha-3.md) passes from $X$ to its
[one-point compactification](../operators/one-point-compactification.md).

## Proof

Each point has a [closed compact neighbourhood](weakly-locally-compact-countably-paracompact-sigma-discrete-implies-locally-relatively-compact.md).
A countably supported nonconvergent ultrafilter admits a
[countable open cover outside it](countably-paracompact-sigma-discrete-ultrafilter-cover.md)
by the small support case, since countable sets have size below
every measurable cardinal. Apply the
[open cover test at infinity](one-point-countable-open-covers-alpha-3.md).
$\blacksquare$
