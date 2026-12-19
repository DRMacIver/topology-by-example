---
name: "Rigid attachments and the fixed-point property"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.fixed-point-property
  - arg1.fixed-point-property
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.compact
  - ~arg1.fixed-point-property
  - result.fixed-point-property
status: lean
lean: TopologyByExample.RigidAttachmentOp.fixedPointProperty_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $\mathcal R(K)$ has the [fixed-point property](../properties/fixed-point-property.md), so does $K$; if $K$ is compact, the converse holds.

## Proof

*From $\mathcal R(K)$ to $K$.* Let $f : K \to K$ be continuous. The map
$(k, z) \mapsto (f(k), 0)$ of $\mathcal R(K)$ into itself has a fixed point
$(k, z)$. Then $z = 0$ and $f(k) = k$.

*From $K$ to $\mathcal R(K)$, for compact $K$.* First, if a space
$Y$ is the union of two closed subspaces $A$ and $B$ with exactly one common
point $q$, and both $A$ and $B$ have the fixed-point property, then so does $Y$.
Let $g : Y \to Y$ be continuous; exchanging the roles of $A$ and $B$ if necessary, suppose $g(q) \in A$. Let
$\rho : Y \to A$ be the retraction sending all of $B$ to $q$. The map
$\rho \circ g$ has a fixed point $a \in A$. If $g(a) \in A$, then
$g(a) = \rho(g(a)) = a$. The other case, $g(a) \in B \setminus A$, is impossible:
it gives $a = \rho(g(a)) = q$, and then $g(q) \in B \setminus A$.

Now put $R_N = (K \times \{0\}) \cup \bigcup_{n < N} \{d_n\} \times T_n$. Each
$T_n$ is homeomorphic to the subset $A_n$ of the rigid dendrite $D$ used in the
[definition](../operators/rigid-attachment.md), and $A_n$ is a retract of $D$:
send every point outside $A_n$ to $p_n$. This map is the identity on the open set
$A_n \setminus \{p_n\} = \{x \in D : x_{s_n} > 0\}$, and it is continuous because
$A_n$ is closed: a limit of points of $A_n \setminus \{p_n\}$ has the spine
coordinate of $p_n$ and is zero on every edge other than the spine, $s_n$ and the
edges growing out of $s_n$; if its $s_n$-th coordinate is zero, so are those of
the edges growing out of $s_n$, and it is $p_n$. As $D$
[has the fixed-point property](../spaces/rigid-dendrite/fixed-point-property.md),
so has its retract $A_n$, and hence $T_n$. Since $R_{N+1}$ is the union of the closed sets $R_N$ and
$\{d_N\} \times T_N$, which meet in the single point $(d_N, 0)$, induction from
$R_0 = K \times \{0\}$ shows that every $R_N$ has the fixed-point property.

Let $\rho_N : \mathcal R(K) \to R_N$ fix $R_N$ and send $(d_n, z)$ to $(d_n, 0)$
for $n \ge N$. It sets to zero the coordinates used by the branches $T_n$ with
$n \ge N$ and keeps all others, so it is a retraction. The coordinates it changes
have index greater than $N$, so $\rho_N \to \mathrm{id}$ uniformly. Let $g$ be a continuous
self-map of $\mathcal R(K)$ and $x_N$ a fixed point of $\rho_N \circ g$ on $R_N$.
The space $\mathcal R(K)$ is [compact](rigid-attachment-compact.md) and
metrizable, so a subsequence of $(x_N)$ converges to some $x$. Along it, the
distance from $g(x_N)$ to $x_N = \rho_N(g(x_N))$ tends to $0$, so $g(x) = x$.
$\blacksquare$
