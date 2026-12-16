---
name: Cozero complementation passes to the first factor if the second is nonempty and separable
kind: transfer
operator: product
clauses:
  - [~result.cozero-complemented, ~arg2.separable, arg1.cozero-complemented]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.CozeroComplementedSpace.fst
lean_proof: "fun h _ ↦ TopologyByExample.CozeroComplementedSpace.fst h"
---
## Statement

Suppose $X\times Y$ is [cozero complemented](../properties/cozero-complemented.md)
and $Y$ is nonempty and [separable](../properties/separable.md).
Then $X$ is cozero complemented.

## Proof

Let $p$ be the projection onto $X$. For a cozero set $U$ of $X$, take
a cozero complement $V$ of $p^{-1}(U)$ in the product.
Then $p(V)$ is [a cozero set](cozero-projection-separable.md) disjoint
from $U$. Since $p$ is continuous and onto, the image $U\cup p(V)$ of
the dense set $p^{-1}(U)\cup V$ is dense in $X$. $\blacksquare$
