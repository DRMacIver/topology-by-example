---
name: "Rigid attachments and path connectedness"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.path-connected
  - result.path-connected
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.path-connected
  - arg1.path-connected
status: lean
lean: TopologyByExample.RigidAttachmentOp.pathConnected_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [path connected](../properties/path-connected.md) if and only if $K$ is.

## Proof

*If.* Each point $(k, z)$ is joined to $(k, 0)$ by a path, trivially if
$z = 0$ and inside $\{d_n\} \times T_n$ if $k = d_n$ and $z \ne 0$. Any two
points of $K \times \{0\}$ are joined by a path, since $K$ is path connected.

*Only if.* $K$ is the image of $\mathcal R(K)$ under the continuous projection
$r(k, z) = k$, and continuous images of path-connected spaces are path
connected. $\blacksquare$
