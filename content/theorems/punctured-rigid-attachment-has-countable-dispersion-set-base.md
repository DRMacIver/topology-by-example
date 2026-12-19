---
name: Countable dispersion sets of punctured rigid attachments
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.has-countable-dispersion-set
  - arg1.has-countable-dispersion-set
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.hasCountableDispersionSet_transfer_base
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). If $\mathcal N(K)$ [has countable dispersion set](../properties/has-countable-dispersion-set.md), so does $K$.

## Proof

$K$ embeds as a closed subspace of $\mathcal N(K)$, and having a countable dispersion set passes to spaces that map injectively and continuously into a space with one. $\blacksquare$
