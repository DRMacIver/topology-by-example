---
name: "Rigid attachments and local connectedness"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.locally-connected
  - result.locally-connected
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.locally-connected
  - arg1.locally-connected
status: lean
lean: TopologyByExample.RigidAttachmentOp.locallyConnected_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [locally connected](../properties/locally-connected.md) if and only if $K$ is.

## Proof

*Only if.* The projection $r(k, z) = k$ is a retraction of $\mathcal R(K)$ onto a
copy of $K$, hence a quotient map, and local connectedness passes to quotient
spaces.

*If.* Consider first a point $(d_n, z)$ with $z \ne 0$. The set
$\{d_n\} \times (T_n \setminus \{0\})$ consists of the points of $\mathcal R(K)$
with positive $s_n$-th coordinate, so it is open in $\mathcal R(K)$. It is
homeomorphic, by restoring the spine coordinate of $p_n$, to the open subset
$\{x \in D : x_{s_n} > 0\}$ of the
[rigid compact dendrite](../spaces/rigid-dendrite/index.md) $D$, which is
[locally connected](../spaces/rigid-dendrite/locally-connected.md). Hence it is
locally connected.

Now consider a point $(k, 0)$. Take a connected open neighbourhood $V$ of $k$ in
$K$ and $\varepsilon > 0$, and let $W$ be the set of points $(k', z)$ of
$\mathcal R(K)$ with $k' \in V$ and $|z| < \varepsilon$, where
$|z| = \sum_e z_e$ is the
[distance from the attachment point](../operators/rigid-attachment.md). The sets
$W$ are open, and since $z_e \le |z|$ they form a neighbourhood base at
$(k, 0)$. Each $W$ is connected: the arc from a point of $W$ to its attachment
point stays in $W$, and $V \times \{0\}$ is a connected subset of $W$.
$\blacksquare$
