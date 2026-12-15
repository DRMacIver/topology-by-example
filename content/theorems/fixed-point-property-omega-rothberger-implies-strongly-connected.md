---
name: A space that has the fixed-point property and is ω-Rothberger is strongly connected
kind: implication
hypotheses:
- fixed-point-property
- omega-rothberger
conclusion: strongly-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T600
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T600 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has the fixed-point property](../properties/fixed-point-property.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is strongly connected](../properties/strongly-connected.md).

## Proof

$X$ [is connected](fixed-point-property-implies-connected.md) and [is Rothberger](omega-rothberger-implies-rothberger.md). Thus $X$ [is strongly connected](connected-rothberger-implies-strongly-connected.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) has the fixed-point property and is ω-Rothberger.
* [The unit interval](../spaces/unit-interval/index.md) has the fixed-point property and is not strongly connected.
* [The space of rational numbers](../spaces/rationals/index.md) is ω-Rothberger and is not strongly connected.
