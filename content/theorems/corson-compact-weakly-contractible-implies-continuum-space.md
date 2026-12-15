---
name: A space that is Corson compact and weakly contractible is a continuum
kind: implication
hypotheses:
- corson-compact
- weakly-contractible
conclusion: continuum-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T472
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T472 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is Corson compact](../properties/corson-compact.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is a continuum](../properties/continuum-space.md).

## Proof

$X$ [is compact](corson-compact-implies-compact.md), [is Hausdorff](corson-compact-implies-t2.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [is connected](path-connected-implies-connected.md).

Thus $X$ [is a continuum](conditions-imply-continuum-space.md). $\blacksquare$

## Examples

* [The Cantor set](../spaces/cantor-set/index.md) is not a continuum and is Corson compact.
* [The real line](../spaces/real-line/index.md) is not a continuum and is weakly contractible.
* [The unit interval](../spaces/unit-interval/index.md) is Corson compact and is weakly contractible.
