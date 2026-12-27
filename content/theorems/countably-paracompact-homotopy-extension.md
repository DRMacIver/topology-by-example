---
name: Homotopy extension from normal countably paracompact spaces
kind: general
concerns: {properties: [normal, t1, countably-paracompact]}
status: lean
lean: TopologyByExample.NormalHomotopy.of_countablyParacompact
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md)
[countably paracompact](../properties/countably-paracompact.md)
[T₁](../properties/t1.md) space $X$. Let $Y$ be an
[absolute neighbourhood retract for normal spaces](normal-anr-extensor.md).
With $I=[0,1]$, every continuous map
$$
f:(A\times I)\cup(X\times\{0\})\longrightarrow Y
$$
extends continuously over $X\times I$.

## Proof

The product $X\times I$ is normal by the product theorem for
countably paracompact normal spaces and compact metric spaces.
It is T₁ and the domain of $f$ is closed in it. The
[neighbourhood extension property](normal-anr-extensor.md)
therefore gives an extension to a neighbourhood. Now
[shrink the time coordinate](normal-homotopy-shrink.md).
$\blacksquare$
