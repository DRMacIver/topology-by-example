---
name: A space that is weakly contractible and zero-dimensional has a σ-locally finite base
kind: implication
hypotheses:
- weakly-contractible
- zero-dimensional
conclusion: sigma-locally-finite-base
status: lean
lean: TopologyByExample.ForbiddenTriples.T757
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T757 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [has a σ-locally finite base](../properties/sigma-locally-finite-base.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is second countable](indiscrete-implies-second-countable.md).

Thus $X$ [has a σ-locally finite base](second-countable-implies-sigma-locally-finite-base.md). $\blacksquare$

## Examples

* [The finite-support power of the fork](../spaces/fork-power/index.md) has no σ-locally finite base and is weakly contractible.
* [The first uncountable ordinal](../spaces/omega-one/index.md) has no σ-locally finite base and is zero-dimensional.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is weakly contractible and is zero-dimensional.
