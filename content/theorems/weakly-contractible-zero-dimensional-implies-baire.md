---
name: A space that is weakly contractible and zero-dimensional is a Baire space
kind: implication
hypotheses:
- weakly-contractible
- zero-dimensional
conclusion: baire
status: lean
lean: TopologyByExample.ForbiddenTriples.T232
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T232 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is a Baire space](../properties/baire.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is compact](indiscrete-implies-compact.md), [is countably compact](compact-implies-countably-compact.md), and [is completely regular](zero-dimensional-implies-completely-regular.md).

It follows that $X$ [is regular](completely-regular-implies-regular.md). Thus $X$ [is a Baire space](countably-compact-regular-implies-baire.md). $\blacksquare$

## Examples

* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is not a Baire space and is weakly contractible.
* [The space of rational numbers](../spaces/rationals/index.md) is not a Baire space and is zero-dimensional.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is weakly contractible and is zero-dimensional.
