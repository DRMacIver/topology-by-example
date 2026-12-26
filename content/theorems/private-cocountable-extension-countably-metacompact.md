---
name: 'Countable metacompactness of the base of a private co-countable extension'
kind: transfer
operator: private-cocountable-extension
clauses:
  - [~result.countably-metacompact, arg1.countably-metacompact]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.countablyMetacompact
---
## Statement

If the [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ is [countably metacompact](../properties/countably-metacompact.md), then so is $X$.

## Proof

The copy of $X$ is closed. Given a countable open cover of $X$, extend the members to
open sets of the extension and add the open complement of $X$. Restrict a point-finite
open refinement of this cover to $X$. The nonempty traces give the required refinement. $\blacksquare$
