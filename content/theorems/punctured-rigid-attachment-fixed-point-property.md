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

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). $\mathcal N(K)$ does not have the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Let $e$ be the edge $s_0$ with which the branch $T_0$ begins, let $\ell = 2^{-e}$
be its length, and let $s(x) \in [0, \ell)$ be the coordinate of
$x \in \mathcal N(K)$ on $e$. Define $f : \mathcal N(K) \to \mathcal N(K)$ by
sending $x$ to the point of the edge $e$ of $\{d_0\} \times T_0$ at height
$(s(x) + \ell)/2$. It is continuous. A fixed point $x$ would lie on $e$ and
satisfy $s(x) = (s(x) + \ell)/2$, so $s(x) = \ell$: it would be the tip of $e$,
which is not in $\mathcal N(K)$. $\blacksquare$
