---
name: A space that has the fixed-point property and is semilocally contractible is path connected
kind: implication
hypotheses:
- fixed-point-property
- semilocally-contractible
conclusion: path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T445
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T445 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has the fixed-point property](../properties/fixed-point-property.md) and [is semilocally contractible](../properties/semilocally-contractible.md), then $X$ [is path connected](../properties/path-connected.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md) and [is connected](fixed-point-property-implies-connected.md). Thus $X$ [is path connected](open-path-components-connected-implies-path-connected.md). $\blacksquare$

## Examples

* [The Erdős star](../spaces/erdos-star/index.md) has the fixed-point property and is not path connected.
* [The unit interval](../spaces/unit-interval/index.md) has the fixed-point property and is semilocally contractible.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not path connected and is semilocally contractible.
