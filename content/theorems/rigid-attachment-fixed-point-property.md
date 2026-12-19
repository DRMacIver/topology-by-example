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
  - ~arg1.fixed-point-property
  - result.fixed-point-property
status: lean
lean: TopologyByExample.RigidAttachmentOp.fixedPointProperty_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ has the [fixed-point property](../properties/fixed-point-property.md) if and only if $K$ does.

## Proof

*From $\mathcal R(K)$ to $K$.* Let $f : K \to K$ be continuous. The map
$(k, z) \mapsto (f(k), 0)$ of $\mathcal R(K)$ into itself has a fixed point
$(k, z)$. Then $z = 0$ and $f(k) = k$.

*From $K$ to $\mathcal R(K)$.* Let $g$ be a continuous self-map of
$\mathcal R(K)$. The map $k\mapsto\pi_1(g(k,0))$ has a fixed point $k$.
If $g(k,0)\ne(k,0)$, it belongs to some attached tree
$A=\{d_n\}\times T_n$ with $k=d_n$, away from its root $r=(k,0)$.

The tree $A$ has the fixed-point property. Indeed its copy in the
[rigid dendrite](../spaces/rigid-dendrite/fixed-point-property.md) is a
retract. Collapse everything outside that subtree to its root. This
retraction is continuous by pasting on two closed sets, the compact
subtree and the complement of its open part where the stem coordinate
is positive.

The same construction gives a retraction $\rho:\mathcal R(K)\to A$.
Take a fixed point $a$ of $\rho\circ g|_A$. Since
$\rho(g(r))=g(r)\ne r$, we have $a\ne r$. Only $a$ itself retracts to
$a$, so $g(a)=a$. $\blacksquare$
