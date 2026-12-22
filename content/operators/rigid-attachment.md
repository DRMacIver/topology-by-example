---
name: Rigid attachment
arity: 1
lean: TopologyByExample.RigidAttachmentOp {arg1}
notation: '\mathcal{R}({arg1})'
phrase: the rigid attachment of {arg1}
---

## Definition

Let $D \subseteq [0, 1]^{\mathbb N}$ be the
[rigid compact dendrite](../spaces/rigid-dendrite/index.md): the tree of edges
$e = 0, 1, 2, \dots$ in which edge $e$ has length $2^{-e}$ and runs in the $e$-th
coordinate direction, edge $0$ is the spine, and every other edge starts at a
dyadic point of an earlier edge. For each $n$ let $s_n$ be the first of the
edges that start on the spine at its $n$-th dyadic point $p_n$, and let $A_n$
consist of $p_n$ together with the points $x \in D$ with $x_{s_n} > 0$. Every
point of $A_n$ has the same spine coordinate as $p_n$. Let $T_n$ be the copy of
$A_n$ obtained by replacing that coordinate by $0$. So each $T_n$ is a compact
connected subset of $[0, 1]^{\mathbb N}$ with more than one point, it contains
the origin $0$, and $T_m \cap T_n = \{0\}$ for $m \ne n$.

Let $K$ be a space. If there is an injective sequence $(d_n)$ in $K$ with dense
range, choose one. The **rigid attachment** $\mathcal R(K)$ is the subspace

$$\mathcal R(K) = (K \times \{0\}) \cup \bigcup_n \{d_n\} \times T_n$$

of $K \times [0, 1]^{\mathbb N}$: a copy of $K$ with the *branch* $T_n$ attached
at the point $d_n$. If $K$ has no such sequence, set
$\mathcal R(K) = K \times \{0\}$.

## Notes

A connected separable metrizable space with at least two points has no isolated
point, so a countable dense subset of it is infinite and can be listed without
repetition. For such $K$ the attachment points are therefore defined and dense.

**The branches.** Every point of $T_n$ other than the origin has positive
$s_n$-th coordinate, and its non-zero coordinates belong to $s_n$ and to edges
growing out of it. Removing the origin leaves $T_n$ connected, since the arc
from any other point towards the origin reaches the edge $s_n$ before it ends.
Removing a point of $T_n$ other than the origin at which $k + 1$ further edges
start leaves exactly $k + 3$ components, and
removing any other point leaves at most two. Here the number $k$ determines the
point, and with it the branch, as in the rigid dendrite, and such points are
dense in $T_n$. Hence every $T_n$ is [rigid](../properties/rigid.md), and no two
of the $T_n$ are homeomorphic.

**Retractions.** The projection $r(k, z) = k$ is a retraction of $\mathcal R(K)$
onto $K \times \{0\}$. For a point $z$ of a branch write $|z| = \sum_e z_e$, the
length of the arc from $0$ to $z$; the sum converges uniformly, so $|z|$ is
continuous in $z$. For $s \ge 0$ let $g_s(z)$ be the point of that arc at
distance $\min(s, |z|)$ from $0$. Its $e$-th coordinate is
$\max(0, \min(z_e, s - \sum_a z_a))$, the sum running over the edges $a$ that
precede $e$ on the way from the root, so $g_s(z)$ is continuous in $(s, z)$. No
coordinate of $g_s(z)$ exceeds that of $z$, and $H((k, z), t) = (k, g_{t|z|}(z))$, $0 \le t \le 1$, is a deformation
retraction of $\mathcal R(K)$ onto $K \times \{0\}$.

**Closedness.** If $K$ is [Hausdorff](../properties/t2.md), then $\mathcal R(K)$
is closed in $K \times [0, 1]^{\mathbb N}$. Let $(k, z)$ be in the closure. If
$z = 0$ it lies in $K \times \{0\}$. If $z_e > 0$, then all points of
$\mathcal R(K)$ near $(k, z)$ have positive $e$-th coordinate, so they lie in the
single set $\{d_n\} \times T_n$ whose branch uses that coordinate. This set is
compact, hence closed, and so contains $(k, z)$.
