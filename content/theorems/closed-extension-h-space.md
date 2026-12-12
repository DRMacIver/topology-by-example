---
name: Every closed extension admits an H-space structure
kind: transfer
operator: closed-extension
clauses:
  - [result.h-space]
status: lean
lean: TopologyByExample.closedExtension_admitsHSpace
---
## Statement

Every [closed extension](../operators/closed-extension.md) admits an
[H-space structure](../properties/h-space.md).

## Proof

Let $Y$ be the extension and $p$ its new point. The constant
multiplication with value $p$ has $p$ as a homotopy unit.
Indeed, set $H(t,y)=p$ for $t<1$ and $H(1,y)=y$. This homotopy
from the constant map to the identity fixes $p$. It is continuous
because each nonempty open set $U$ contains $p$ and has inverse image
$$
([0,1)\times Y)\cup([0,1]\times U),
$$
open in $[0,1]\times Y$. $\blacksquare$
