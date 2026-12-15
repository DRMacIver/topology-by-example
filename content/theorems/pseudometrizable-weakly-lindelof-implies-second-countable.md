---
name: A space that is pseudometrizable and weakly Lindelöf is second countable
kind: implication
hypotheses:
- pseudometrizable
- weakly-lindelof
conclusion: second-countable
status: lean
lean: TopologyByExample.ForbiddenTriples.T085
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T085 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is pseudometrizable](../properties/pseudometrizable.md) and [is weakly Lindelöf](../properties/weakly-lindelof.md), then $X$ [is second countable](../properties/second-countable.md).

## Proof

$X$ [has a σ-locally finite base](pseudometrizable-implies-sigma-locally-finite-base.md). Thus $X$ [is second countable](weakly-lindelof-sigma-locally-finite-base-implies-second-countable.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is pseudometrizable and is not second countable.
* [The circle](../spaces/circle/index.md) is pseudometrizable and is weakly Lindelöf.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is not second countable and is weakly Lindelöf.
