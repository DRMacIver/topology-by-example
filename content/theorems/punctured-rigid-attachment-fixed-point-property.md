---
name: Punctured rigid attachments lack the fixed-point property
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.fixed-point-property
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.fixedPointProperty_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). $\mathcal N(K)$ does not have the [fixed point property](../properties/fixed-point-property.md).

## Proof

Let $e$ be the first edge of the branch $T_0$, of length $\ell$, and let $s(x) \in [0, \ell)$ be the coordinate of $x \in \mathcal N(K)$ on $e$. The map sending $x$ to the point of $e$ at height $(s(x) + \ell)/2$ is continuous. A fixed point would lie on $e$ with $s = (s + \ell)/2$, that is, $s = \ell$: the free end of $e$, which is not in $\mathcal N(K)$. $\blacksquare$
