---
name: Homotopy groups of the factors are those of finite polyhedra
status: lean
lean: TopologyByExample.ConnectedBabelCube.exists_homotopyGroup_mulEquiv_realization
order: 12
references:
  - {source: mccord-1966-finite-spaces, locator: "Theorems 1 and 2"}
---
## Statement

Let $n \ge 1$, let $x \in \mathcal{C}$ and let $X \in \mathcal{K}$. Then there are a nonempty
finite partial order $P$ whose topology of upper sets is connected and a point $w$ of the geometric realisation $|K(P)|$ of the
order complex of $P$ such that $\pi_n(X, x_X) \cong \pi_n(|K(P)|, w)$.

Here the *order complex* $K(P)$ is the simplicial complex whose simplices are the nonempty chains
of $P$, and the topology of upper sets has as open sets the subsets $U \subseteq P$ such that
$a \in U$ and $a \le b$ imply $b \in U$.

## Proof

We prove more generally that the conclusion holds for every nonempty connected finite space $Y$ and
every point $y \in Y$ (with $\pi_n(Y, y)$ in place of $\pi_n(X, x_X)$). We write $a \sim b$ for two
points of $Y$ that have the same open neighbourhoods.

*Step 1: reduction to a $T_0$ space.* Let $Q = Y / {\sim}$ with the quotient map $q : Y \to Q$.
Every open set of $Y$ is a union of $\sim$-classes, so $q(V)$ is open in $Q$ for open $V \subseteq Y$
and $q^{-1}(q(V)) = V$. Two points of $Q$ with the same open neighbourhoods have preimages with the
same open neighbourhoods, so $Q$ is $T_0$. It is finite, nonempty and connected, being a continuous
image of $Y$.

Choose a point of each class, taking $y$ for the class of $y$, and let $s : Q \to Y$ send each class
to the chosen point. Then $q \circ s = \mathrm{id}_Q$. The map $s$ is continuous: for open $V
\subseteq Y$, the set $s^{-1}(V)$ is the set of classes whose chosen point lies in $V$, and since
$V$ is a union of classes this is $q(V)$, which is open. The composite $s \circ q$ sends each point
to a point with the same open neighbourhoods. Define $H : Y \times [0, 1] \to Y$ by $H(z, 0) = z$
and $H(z, t) = s(q(z))$ for $t > 0$. For an open set $V$ we have $z \in V$ if and only if
$s(q(z)) \in V$, so $H^{-1}(V) = V \times [0, 1]$, which is open. So $H$ is a homotopy from
$\mathrm{id}_Y$ to $s \circ q$, and it fixes $y$ throughout because $s(q(y)) = y$. So $q$ and $s$ are
inverse homotopy equivalences of pointed spaces, and $q$ induces an isomorphism
$\pi_n(Y, y) \to \pi_n(Q, q(y))$.

*Step 2: a finite $T_0$ space is a poset.* For $a, b \in Q$ write $a \le b$ if every open set
containing $a$ contains $b$. This is a preorder, and it is antisymmetric because $Q$ is $T_0$. The
intersection of all open neighbourhoods of $a$ is the set $\{b : a \le b\}$; since $Q$ is finite it
is an open neighbourhood of $a$. Hence an open set is an upper set, and conversely an upper set is
the union of the sets $\{b : a \le b\}$ over its elements $a$, so it is open. Thus $Q$ is a finite
partial order $P$ with the topology of upper sets, and this topology is connected.

*Step 3: McCord's theorem.* Each point of $|K(P)|$ lies in the interior of a unique simplex, that
is, a chain $c_0 < \dots < c_k$; let $\mu : |K(P)| \to P$ send it to $c_k$. For $a \in P$ the
preimage of $\{b : a \le b\}$ is the union of the interiors of the simplices whose chain contains an
element $\ge a$, which is open, since it is the union of the open stars of the vertices $\ge a$. So
$\mu$ is continuous. By McCord's theorem on finite spaces, $\mu$ is a weak homotopy equivalence: it
induces isomorphisms $\pi_n(|K(P)|, w) \to \pi_n(P, \mu(w))$ for all $n \ge 1$ and all points $w$.
Take for $w$ the vertex $q(y)$ of $|K(P)|$. Combining with Step 1,
$\pi_n(Y, y) \cong \pi_n(P, q(y)) \cong \pi_n(|K(P)|, w)$.

Every $X \in \mathcal{K}$ is a nonempty connected finite space, so this applies with $Y = X$ and
$y = x_X$. $\blacksquare$
