---
name: Point stabilizers over a disconnected space
kind: transfer
operator: product
clauses:
  - [arg1.connected, arg2.rigid, result.nontrivial-point-stabilizers]
exchange: true
status: lean
lean: TopologyByExample.RigidChainProduct.stabilizers_of_disconnected
---
## Statement

If $X$ is [disconnected](../properties/connected.md) and $Y$
is not [rigid](../properties/rigid.md), then every point of
the [product](../operators/product.md) $X\times Y$ has a
[nontrivial stabilizer](../properties/nontrivial-point-stabilizers.md).

The same holds with the two factors exchanged.

## Proof

Given $(x,y)$, take a nonempty clopen set $U\subseteq X$ missing $x$.
On $U\times Y$ act by a nonidentity homeomorphism of $Y$ in the
second coordinate. On its clopen complement act by the identity.
The resulting homeomorphism fixes $(x,y)$ and moves a point over
each member of $U$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
