---
name: The fundamental group is a product of all finitely presented groups
status: lean
lean: TopologyByExample.ConnectedBabelCube.nonempty_fundamentalGroup_mulEquiv_pi_prod_of_isFinitelyPresented
order: 10
references:
  - {source: mccord-1966-finite-spaces, locator: "Theorems 1 and 2"}
---
## Statement

Let $(G_j)_{j \in J}$ be a family of finitely presented groups containing exactly one group from
each isomorphism class of finitely presented groups. Then for every $x \in \mathcal{C}$ the group
$\pi_1(\mathcal{C}, x)$ is isomorphic to $\prod_{(j, n) \in J \times \mathbb{N}} G_j$.

## Proof

By the [product formula](fundamental-group.md),
$\pi_1(\mathcal{C}, x) \cong \prod_{X \in \mathcal{K}} \pi_1(X, x_X)$. Every $X \in \mathcal{K}$ is
path connected, because [finite spaces are Alexandrov](../../../theorems/finite-implies-alexandrov.md),
[Alexandrov spaces are locally path connected](../../../theorems/alexandrov-implies-locally-path-connected.md)
and [connected, locally path connected spaces are path connected](../../../theorems/connected-locally-path-connected-implies-path-connected.md), so the isomorphism class of
$\pi_1(X, x_X)$ does not depend on the base point; write it $\pi_1(X)$. The proof is in four steps.

*Step 1: $\pi_1(X)$ is finitely presented for every $X \in \mathcal{K}$.* By
[the homotopy groups of the factors](homotopy-group-factors.md), $\pi_1(X) \cong \pi_1(|K(P)|)$ for
the realisation $|K(P)|$ of the order complex $K(P)$ of a finite partial order $P$. This
complex is a finite simplicial complex, and the fundamental group of a finite simplicial complex is
finitely presented at every point: the path component of a point $w$ is the realisation of a
connected finite subcomplex, and $w$ is joined by a path to a vertex of its simplex, so it is
enough to treat a connected finite complex at a vertex. There, take as generators the oriented
edges, and as relations that the edges of a chosen spanning tree are trivial, that reversing an
edge inverts it, and that the three edges of every $2$-simplex multiply to the identity.
This is the edge-path group, a standard description of $\pi_1$ of a simplicial complex.

*Step 2: every finitely presented group $G$ is $\pi_1(X)$ for some $X \in \mathcal{K}$.* Let
$G = \langle S \mid R \rangle$ with $S$ and $R$ finite. The presentation complex, which has one
vertex, a loop for each generator and a disc attached along the word of each relator, is a finite
connected CW complex with fundamental group $G$, and it is homotopy equivalent to the realisation
$|K|$ of a finite connected simplicial complex $K$, so $\pi_1(|K|) \cong G$. Let $P$ be the poset of nonempty simplices of $K$
ordered by inclusion, with the topology of upper sets. The order complex $K(P)$ is the barycentric
subdivision of $K$, so $|K(P)|$ is homeomorphic to $|K|$ and is path connected. The space $P$ is
connected: every simplex contains a vertex, and a vertex $v$ lies in the edge $\{v, v'\}$ for each
neighbour $v'$, so the connectedness of $K$ joins any two simplices by a chain of comparable pairs, and a
comparable pair $a \le b$ is not separated by open sets, since every open set containing $a$
contains $b$. Moreover $P$ is nonempty, and it is T₀: of two distinct simplices $a \ne b$ one, say $a$, is not
contained in the other, and the upper set $\{c : a \subseteq c\}$ is an open set containing $a$
and not $b$. So $P$ is homeomorphic to a member $X$ of $\mathcal{K}$. Since $X$ is homeomorphic to $P$, McCord's theorem, in the form recalled in
[the homotopy groups of the factors](homotopy-group-factors.md), and the path connectedness of
$|K(P)|$ give $\pi_1(X) \cong \pi_1(P) \cong \pi_1(|K(P)|) \cong G$.

*Step 3: each isomorphism class occurs for infinitely many factors.* Let $X \in \mathcal{K}$. For
$m \ge 1$ the product $X \times L_m$ with the $m$-point chain $L_m$ (with the topology of upper sets)
is nonempty, connected and T₀, it has $m \cdot |X|$ points, and $\pi_1(X \times L_m) \cong \pi_1(X)$
because $L_m$ is contractible, as shown in
[the realisations of homotopy groups](homotopy-group-realisations.md). Distinct $m$ give
non-homeomorphic spaces, since they have different numbers of points. Each is homeomorphic to
exactly one member of $\mathcal{K}$, so infinitely many members $Y$ of $\mathcal{K}$ have
$\pi_1(Y) \cong \pi_1(X)$.

*Step 4: regrouping.* For $j \in J$ let $\mathcal{K}_j$ be the set of $X \in \mathcal{K}$ with
$\pi_1(X) \cong G_j$. By Step 1 each $\pi_1(X)$ is finitely presented, so it is isomorphic to
exactly one $G_j$, and the sets $\mathcal{K}_j$ partition $\mathcal{K}$. By Step 2 each is nonempty,
so by Step 3 it is infinite; it is countable because $\mathcal{K}$ is. Fix a bijection
$\mathcal{K}_j \to \mathbb{N}$ and an isomorphism $\pi_1(X, x_X) \cong G_j$ for each
$X \in \mathcal{K}_j$. Then
$$\prod_{X \in \mathcal{K}} \pi_1(X, x_X) \cong \prod_{j \in J} \prod_{X \in \mathcal{K}_j} G_j
\cong \prod_{(j, n) \in J \times \mathbb{N}} G_j. \qquad \blacksquare$$
