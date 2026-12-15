---
name: A space that has the fixed-point property and is ω-Rothberger is pseudocompact
kind: implication
hypotheses:
- fixed-point-property
- omega-rothberger
conclusion: pseudocompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T860
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T860 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has the fixed-point property](../properties/fixed-point-property.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is pseudocompact](../properties/pseudocompact.md).

## Proof

$X$ [is connected](fixed-point-property-implies-connected.md), [is Rothberger](omega-rothberger-implies-rothberger.md), and [is strongly connected](connected-rothberger-implies-strongly-connected.md). Thus $X$ [is pseudocompact](strongly-connected-implies-pseudocompact.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) has the fixed-point property and is ω-Rothberger.
* [The Erdős star](../spaces/erdos-star/index.md) has the fixed-point property and is not pseudocompact.
* [The space of rational numbers](../spaces/rationals/index.md) is ω-Rothberger and is not pseudocompact.
