---
name: Products of radial spaces with Alexandrov spaces
kind: transfer
operator: product
clauses:
  - [~arg1.radial, ~arg2.alexandrov, result.radial]
exchange: true
status: lean
lean: TopologyByExample.radial_prod_alexandrov_right
lean_proof: "fun _ _ ↦ TopologyByExample.radial_prod_alexandrov_right"
---
## Statement

If $X$ is [radial](../properties/radial.md) and $Y$ is
[Alexandrov](../properties/alexandrov.md), then $X\times Y$ is radial.

The same holds with the two factors exchanged.

## Proof

Let $(x,y)\in\overline A$ and let $V$ be the least open neighbourhood
of $y$. The projection of $A\cap(X\times V)$ onto $X$ has $x$ in its
closure. Take a well-ordered net from this projection converging to $x$
and lift each term to a point of $A$ with second coordinate in $V$.
The second coordinates already lie in every neighbourhood of $y$, so
the lifted net converges to $(x,y)$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
