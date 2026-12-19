---
name: "Rigid attachments are rigid"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - result.rigid
status: lean
lean: TopologyByExample.RigidAttachmentOp.rigid_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [rigid](../properties/rigid.md).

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

Write $O=\mathcal R(K)\setminus(K\times\{0\})$. For any other point of $O$
the complement has at most two components. At an interior point of an
edge $p$ of height $h$ where no new edge starts, the two parts are
$\{y_p>h\}$ and $\{y_p<h\}$. Deleting a tip or a point reached only after
infinitely many edges leaves the space connected.

The [rigid dendrite](../spaces/rigid-dendrite/index.md) uses each index $k$
only once, so $b$ is the unique point of $O$ whose deletion leaves exactly
$k+3$ components. A self-homeomorphism $g$ must therefore fix $b$ whenever
$g(b)\in O$.

The branch points are dense in each attached tree, and the roots are dense
in the base. In particular $O$ is dense and open, so $g^{-1}(O)$ is dense
and open too. The branch points in $g^{-1}(O)$ are dense in the whole
space. Since $g$ fixes them and the space is Hausdorff, $g$ is the identity.
$\blacksquare$
