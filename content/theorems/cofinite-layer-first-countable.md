---
name: 'No cofinite layer extension is first countable'
kind: transfer
operator: cofinite-layer
clauses:
  - [~result.first-countable]
status: lean
lean: TopologyByExample.CofiniteLayer.not_firstCountableTopology
---
## Statement

No [cofinite layer extension](../operators/cofinite-layer.md) is
[first countable](../properties/first-countable.md).

## Proof

Fix a point $x$ of the added layer. A countable family of open
neighbourhoods of $x$ omits in total at most countably many of the
uncountably many added points. Choose $y\ne x$ in the layer belonging
to all these neighbourhoods. The open complement of $\{y\}$ contains
$x$ but contains no member of the family. $\blacksquare$
