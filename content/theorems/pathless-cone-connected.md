---
name: Uniform cones with lexicographic height are connected
kind: transfer
operator: pathless-cone
clauses:
  - [result.connected]
lean: instance
status: lean
---
## Statement

Every [uniform cone with lexicographic height](../operators/pathless-cone.md) is
[connected](../properties/connected.md).

## Proof

Let $C_K(X) = \{v\} \cup \bigl(X \times (K \setminus \{0_K\})\bigr)$ be the
uniform cone with lexicographic height over a space $X$. If $X$ is empty, then
$C_K(X) = \{v\}$ is a one-point space and hence connected.

Otherwise, for each $x \in X$ define the radial map $r_x : K \to C_K(X)$ by
$r_x(0_K) = v$ and $r_x(t) = (x, t)$ for $t > 0_K$. To see that $r_x$ is
continuous, let $U \subseteq C_K(X)$ be open. The intersection
$r_x^{-1}(U) \cap (K \setminus \{0_K\})$ is open in $K \setminus \{0_K\}$
because $t \mapsto (x, t)$ is continuous into the open cylinder
$X \times (K \setminus \{0_K\})$; and if $0_K \in r_x^{-1}(U)$, then $v \in U$,
so $U$ contains $\{v\} \cup (X \times (0_K, \varepsilon))$ for some
$\varepsilon > 0_K$, whence $[0_K, \varepsilon) \subseteq r_x^{-1}(U)$.

Since $K$ is [connected](../spaces/lexicographic-hilbert-cube/connected.md),
each image $r_x(K)$ is connected. These images all contain $v$ and their union
is $C_K(X)$, so $C_K(X)$ is connected. $\blacksquare$
