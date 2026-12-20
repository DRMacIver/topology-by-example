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

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). If $\mathcal N(K)$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md), so does $K$.

## Proof

Let $D$ be a countable dispersion set of $\mathcal N(K)$, and put
$E = \{k \in K : (k, 0) \in D\}$, a countable set. The map $k \mapsto (k, 0)$
embeds $K \setminus E$ in $\mathcal N(K) \setminus D$, which is totally
disconnected. So $K \setminus E$ is totally disconnected. $\blacksquare$
