---
name: Homotopy groups of finite polyhedra occur as those of infinitely many factors
status: lean
lean: TopologyByExample.ConnectedBabelCube.infinite_setOf_homotopyGroup_mulEquiv_realization_at
order: 13
references:
  - {source: mccord-1966-finite-spaces, locator: "Theorems 1 and 2"}
---
## Statement

Let $n \ge 1$, let $x \in \mathcal{C}$, let $P$ be a finite partial order whose topology of upper
sets is connected, and let $w$ be a point of the geometric realisation $|K(P)|$ of its order complex. Then there are infinitely
many $X \in \mathcal{K}$ with $\pi_n(X, x_X) \cong \pi_n(|K(P)|, w)$.

The order complex and the topology of upper sets are as in the
[homotopy groups of the factors](homotopy-group-factors.md).

## Proof

The set $P$ is nonempty, since $|K(P)|$ has a point. For $m \ge 1$ let $L_m$ be the chain
$0 < 1 < \dots < m - 1$ with the topology of upper sets, and let $Y_m = P \times L_m$.

*Each $Y_m$ is a nonempty connected finite T₀ space, and the $Y_m$ are pairwise non-homeomorphic.*
A product of connected spaces is connected, and $L_m$ is connected because each of its nonempty open
sets contains the point $m - 1$. The topology of upper sets of a partial order is T₀: of two
distinct points $a \ne b$ one, say $a$, satisfies $a \not\le b$, and the upper set
$\{c : a \le c\}$ contains $a$ and not $b$. So $P$ and $L_m$ are T₀, and so is their product. The space $Y_m$ has $m \cdot |P|$ points, and these numbers are
distinct for distinct $m$. So the homeomorphism classes of the $Y_m$ are distinct, and each contains
exactly one element $X_m$ of $\mathcal{K}$; the $X_m$ are infinitely many distinct factors.

*$L_m$ has trivial homotopy groups.* Define $H : L_m \times [0, 1] \to L_m$ by $H(z, 0) = z$ and
$H(z, t) = m - 1$ for $t > 0$. If $U \subseteq L_m$ is open and nonempty then $m - 1 \in U$ and
$H^{-1}(U) = (U \times [0, 1]) \cup (L_m \times (0, 1])$, which is open; and $H^{-1}(\varnothing) =
\varnothing$. So $H$ is a homotopy from the identity to a constant map, $L_m$ is contractible, and
its homotopy groups are trivial at every point.

*Path connectedness.* Each $X_m$ is path connected, because
[finite spaces are Alexandrov](../../../theorems/finite-implies-alexandrov.md),
[Alexandrov spaces are locally path connected](../../../theorems/alexandrov-implies-locally-path-connected.md)
and [connected, locally path connected spaces are path connected](../../../theorems/connected-locally-path-connected-implies-path-connected.md).

*The homotopy groups of $X_m$.* Let $\phi : Y_m \to X_m$ be a homeomorphism and let $p \in P$ and
$l \in L_m$. By the argument of the [homotopy groups of a product](homotopy-groups.md), which works
for a product of two spaces, $\pi_n(Y_m, (p, l)) \cong \pi_n(P, p) \times \pi_n(L_m, l)$, and the
second factor is trivial, so $\pi_n(Y_m, (p, l)) \cong \pi_n(P, p)$. Since $\phi$ is a
homeomorphism, $\pi_n(X_m, \phi(p, l)) \cong \pi_n(P, p)$. The space $X_m$ is path connected,
so its homotopy group does not depend on the base point up to isomorphism, and
$\pi_n(X_m, x_{X_m}) \cong \pi_n(P, p)$.

*Passing to the realisation.* With $\mu : |K(P)| \to P$ the map of the
[homotopy groups of the factors](homotopy-group-factors.md), McCord's theorem gives
$\pi_n(|K(P)|, w) \cong \pi_n(P, \mu(w))$. Taking $p = \mu(w)$,
$\pi_n(X_m, x_{X_m}) \cong \pi_n(|K(P)|, w)$ for every $m \ge 1$. $\blacksquare$
