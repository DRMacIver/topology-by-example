---
name: "Rigid attachments of spaces without cut points are rigid"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - arg1.has-cut-point
  - result.rigid
status: lean
lean: TopologyByExample.RigidAttachmentOp.rigid_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $K$ has no [cut point](../properties/has-cut-point.md), then $\mathcal R(K)$ is [rigid](../properties/rigid.md).

## Proof

Fix an edge $p$ of the branch $T_n$, that is, $s_n$ or an edge growing out of it.
Let $b = (d_n, z)$ be a point of $p$, at height $a$ say, at which $k + 1$ further
edges $c_0, \dots, c_k$ start. Then $\mathcal R(K) \setminus \{b\}$ is the
disjoint union of the $k + 3$ non-empty open sets

$$U_j = \{x : x_{c_j} > 0\} \quad (0 \le j \le k), \qquad V = \{x : x_p > a\}, \qquad W = \{x : x_p < a\},$$

where $x_e$ is the coordinate of $x$ on the edge $e$. Indeed, a point with
$x_{c_j} > 0$ has $x_p = a$ and no other $c_i$ positive, and a point with
$x_p = a$ and every $x_{c_j} = 0$ is $b$. Each of these sets is connected: each
point of $U_j$ or of $V$ is joined, along its branch towards the root and inside
the set, to a point of the segment of $c_j$ or of $p$ next to $b$; and each point
of $W$ is joined inside $W$ to $K \times \{0\}$, which is connected and contained
in $W$. So $b$ is a point whose complement has exactly $k + 3$ components.

The complement of any other point $x$ has at most two components. If $x$ is
an inner point of an edge $p$, at a height $h$ where no edge starts, they are the
parts
$\{y_p > h\}$ and $\{y_p < h\}$. If $x$ is the far end of an edge, or a point
reached only after infinitely many edges, its complement is connected. If
$x = (k', 0)$, its complement consists of $(K \setminus \{k'\}) \times \{0\}$,
which is connected because $K$ has no cut point, together with the branches, all
of which are attached to this set except possibly one attached at $k'$.

The number $k$ determines the edge $p$, and with it $n$, as well as the position
of the point on $p$; this is how the
[rigid dendrite](../spaces/rigid-dendrite/index.md) is built. A
self-homeomorphism $h$ of $\mathcal R(K)$ preserves the number of components of
the complement of a point, so $h(b)$ is again a point where edges start, with the
same $k$; that is, $h(b) = b$. These
points are dense in every branch, and the branches accumulate on
$K \times \{0\}$ because the attachment points are dense in $K$. Hence $h$ is the
identity on a dense set, and therefore everywhere. $\blacksquare$
