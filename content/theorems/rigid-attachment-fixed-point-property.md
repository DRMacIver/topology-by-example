---
name: "Rigid attachments and the fixed-point property"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.fixed-point-property
  - arg1.fixed-point-property
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.compact
  - ~arg1.fixed-point-property
  - result.fixed-point-property
status: lean
lean: TopologyByExample.RigidAttachmentOp.fixedPointProperty_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $\mathcal R(K)$ has the [fixed-point property](../properties/fixed-point-property.md), so does $K$; if $K$ is compact, the converse holds.

## Proof

If $f : K \to K$ is continuous, the map $x \mapsto (f(r(x)), 0)$ of $\mathcal R(K)$ has a fixed point $x$, and then $r(x)$ is a fixed point of $f$. For compact $K$, a continuous self-map $g$ of $\mathcal R(K)$ is compared with $r \circ g$ on $K$ and with the retractions of the branches onto their arcs; a fixed point of $r \circ g$ restricted to $K$ either is fixed by $g$ or lies at an attachment point whose branch, a dendrite, is mapped into itself, and dendrites have the fixed-point property. $\blacksquare$
