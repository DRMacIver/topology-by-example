---
value: true
status: lean
lean: TopologyByExample.DeletedRadius.hereditarilyLindelofSpace
---
Let $A$ be a subset of the plane and $\mathcal{U}$ a family of open sets covering it; we find a
countable subfamily covering $A$. For $U \in \mathcal{U}$ let
$U^\circ$ be its interior in the Euclidean topology. The Euclidean plane is second countable, so
countably many sets $U^\circ$ have the same union $E$ as all of them. For each point $z$ of
$R = A \setminus E$ choose $U_z \in \mathcal{U}$ and $r_z > 0$ with $B_{r_z}(z) \subseteq U_z$. It
suffices to show that $R$ is countable: then countably many members of $\mathcal{U}$ cover $E$,
and the sets $U_z$, $z \in R$, cover $R$.

The set $B_{r}(z) \setminus \{z\}$ is the disc $D_r(z)$ without the closed horizontal ray from $z$
to the right, so it is Euclidean open; hence $B_{r_z}(z) \setminus \{z\} \subseteq U_z^\circ
\subseteq E$. So for distinct $z, w \in R$, the point $w$ is not in $B_{r_z}(z)$. Now fix $n$ and
suppose $z \neq w$ are points of $R$ with $r_z, r_w > 1/(n+1)$ whose coordinates differ by less
than $1/(2(n+1))$. Then $w \in D_{r_z}(z)$, so $w$ lies on the deleted radius of $z$, to the right
of $z$; symmetrically $z$ lies to the right of $w$, which is impossible. So the balls of radius
$1/(4(n+1))$ about the points $z \in R$ with $r_z > 1/(n+1)$ are pairwise disjoint, and there are countably many of them since
the plane is separable. Taking the union over $n$, $R$ is countable. $\blacksquare$
