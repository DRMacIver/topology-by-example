---
name: Connectedness and a dispersion point in the right attachment
kind: transfer
operator: right-attachment
clauses:
  - [result.connected]
  - [result.has-isolated-point]
  - [~arg1.totally-disconnected, result.has-dispersion-point]
status: lean
lean: TopologyByExample.RightAttachment.preconnected
lean_proof: >-
  ⟨TopologyByExample.RightAttachment.preconnected, inferInstance,
  fun h ↦ by let := h; exact TopologyByExample.RightAttachment.dispersion⟩
---
## Statement

The [right attachment](../operators/right-attachment.md) is connected
and has an isolated point $p$. If $X$ is totally disconnected, then
$p$ is a dispersion point.

## Proof

The singleton $\{p\}$ is open. Any clopen set containing $p$ contains
every shadow, since every neighbourhood of a shadow contains $p$.
For each $(q,x)$ this set contains $(t,x)$ for all rationals $t$
sufficiently close to $q$ on the right, by openness at $s_q$.
Closedness gives $(q,x)$ as well.

Off $p$, the map taking $s_q$ and $(q,x)$ to $q$ is continuous.
A connected subset therefore lies in one fibre, since $\mathbb Q$
is totally disconnected. Each fibre is the disjoint topological sum
of a copy of $X$ and the shadow, which is isolated there by $W(q,r)$.
Thus if $X$ is totally disconnected so is the complement of $p$.
$\blacksquare$
