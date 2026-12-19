---
name: Punctured rigid attachments and countable dispersion sets
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.has-countable-dispersion-set
  - result.has-countable-dispersion-set
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.hasCountableDispersionSet_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). If $K$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md), so does $\mathcal N(K)$.

## Proof

$\mathcal R(K)$ has a
[countable dispersion set](rigid-attachment-has-countable-dispersion-set.md) $D$.
The set $D \cap \mathcal N(K)$ is countable, and its complement in
$\mathcal N(K)$ is a subspace of $\mathcal R(K) \setminus D$, so it is totally
disconnected. $\blacksquare$
