---
name: A space that satisfies the countable chain condition and is pseudometrizable is k-Lindelöf
kind: implication
hypotheses:
- countable-chain-condition
- pseudometrizable
conclusion: k-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T052
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T052 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [satisfies the countable chain condition](../properties/countable-chain-condition.md) and [is pseudometrizable](../properties/pseudometrizable.md), then $X$ [is k-Lindelöf](../properties/k-lindelof.md).

## Proof

$X$ [is weakly Lindelöf](countable-chain-condition-implies-weakly-lindelof.md), [has a σ-locally finite base](pseudometrizable-implies-sigma-locally-finite-base.md), and [is second countable](weakly-lindelof-sigma-locally-finite-base-implies-second-countable.md). Thus $X$ [is k-Lindelöf](second-countable-implies-k-lindelof.md). $\blacksquare$

## Examples

* [Half-disc topology](../spaces/half-disc/index.md) satisfies the countable chain condition and is not k-Lindelöf.
* [The circle](../spaces/circle/index.md) satisfies the countable chain condition and is pseudometrizable.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not k-Lindelöf and is pseudometrizable.
