---
name: Cozero complementation passes to the second factor if the first is nonempty and separable
kind: transfer
operator: product
clauses:
  - [~result.cozero-complemented, ~arg1.separable, arg2.cozero-complemented]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CozeroComplementedSpace.snd
lean_proof: "fun h _ ↦ TopologyByExample.CozeroComplementedSpace.snd h"
---
## Statement

Suppose $X\times Y$ is [cozero complemented](../properties/cozero-complemented.md)
and $X$ is nonempty and [separable](../properties/separable.md).
Then $Y$ is cozero complemented.

## Proof

Let $p$ be the projection onto $Y$. For a cozero set $U$ of $Y$, take
a cozero complement $V$ of $p^{-1}(U)$ in the product.
Then $p(V)$ is [a cozero set](cozero-projection-separable.md) disjoint
from $U$. Since $p$ is continuous and onto, the image $U\cup p(V)$ of
the dense set $p^{-1}(U)\cup V$ is dense in $Y$. $\blacksquare$
