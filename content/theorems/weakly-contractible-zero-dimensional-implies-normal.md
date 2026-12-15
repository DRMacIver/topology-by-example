---
name: A space that is weakly contractible and zero-dimensional is normal
kind: implication
hypotheses:
- weakly-contractible
- zero-dimensional
conclusion: normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T262
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T262 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is normal](../properties/normal.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is ultraconnected](indiscrete-implies-ultraconnected.md).

Thus $X$ [is normal](ultraconnected-implies-normal.md). $\blacksquare$

## Examples

* [The telophase space](../spaces/telophase/index.md) is not normal and is weakly contractible.
* [Novak's space](../spaces/novak-space/index.md) is not normal and is zero-dimensional.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is weakly contractible and is zero-dimensional.
