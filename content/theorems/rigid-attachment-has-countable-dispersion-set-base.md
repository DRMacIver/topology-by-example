---
name: "Countable dispersion sets of rigid attachments"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.has-countable-dispersion-set
  - arg1.has-countable-dispersion-set
status: lean
lean: TopologyByExample.RigidAttachmentOp.hasCountableDispersionSet_transfer_base
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $\mathcal R(K)$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md), so does $K$.

## Proof

Having a countable dispersion set passes to subspaces, and $K$ embeds in $\mathcal R(K)$. $\blacksquare$
