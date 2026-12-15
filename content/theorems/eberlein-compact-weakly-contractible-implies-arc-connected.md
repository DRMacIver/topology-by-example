---
name: A space that is Eberlein compact and weakly contractible is arc connected
kind: implication
hypotheses:
- eberlein-compact
- weakly-contractible
conclusion: arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T155
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T155 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is Eberlein compact](../properties/eberlein-compact.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is arc connected](../properties/arc-connected.md).

## Proof

$X$ [is Corson compact](eberlein-compact-implies-corson-compact.md), [is Hausdorff](corson-compact-implies-t2.md), and [is path connected](weakly-contractible-implies-path-connected.md). Thus $X$ [is arc connected](hausdorff-path-connected-implies-arc-connected.md). $\blacksquare$

## Examples

* [The Cantor set](../spaces/cantor-set/index.md) is not arc connected and is Eberlein compact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not arc connected and is weakly contractible.
* [The unit interval](../spaces/unit-interval/index.md) is Eberlein compact and is weakly contractible.
