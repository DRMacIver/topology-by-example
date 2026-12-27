---
name: 'Every private extension is an almost P-space'
kind: transfer
operator: private-extension
clauses:
  - [result.almost-p-space]
status: lean
lean: TopologyByExample.PrivateExtension.almostP
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$
is an [almost P-space](../properties/almost-p-space.md).

## Proof

For each original point $x$, every open neighbourhood contains
the isolated point $x_0$. At each added point take the point itself.
Apply the [isolated point criterion](almost-p-from-isolated-specialisations.md). $\blacksquare$
