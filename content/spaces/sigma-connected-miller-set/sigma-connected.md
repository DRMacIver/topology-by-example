---
value: true
status: lean
lean: TopologyByExample.SigmaConnectedMillerSet.sigmaConnected
lean_proof: TopologyByExample.SigmaConnectedMillerSet.sigmaConnected required_pos_ch
---
## Proof

We show that whenever $M = \bigcup_{n \in \mathbb{N}} F_n$ with the sets $F_n$ pairwise disjoint and
closed in $M$, some $F_m$ equals $M$. A finite partition is covered by allowing empty sets $F_n$.
The proof has three parts: two facts about the arcs $L_x$, a lemma about large subsets of $K$, and
the use of the extra points.

### Partner maps

Define $u, l \colon C \to C$ by $u(x) = 1 - x$, by $l(x) = 2c(x) - x$ for $x \ne 0$, and by
$l(0) = 0$.

*Claim 1: $u$ and $l$ are homeomorphisms of $C$ onto itself; $L_x$ and $L_{u(x)}$ both contain
$a^+(x)$, and $L_x$ and $L_{l(x)}$ both contain $a^-(x)$.* Write each $x \in C$ as
$x = \sum_{i \ge 1} d_i 3^{-i}$ with digits $d_i \in \{0, 2\}$, which determine $x$. The map $u$
replaces every digit $d_i$ by $2 - d_i$, so it maps $C$ onto $C$; it is a continuous involution,
hence a homeomorphism, and $|u(x) - \frac{1}{2}| = |x - \frac{1}{2}|$ gives $a^+(u(x)) = a^+(x)$.
Let $x \in C_n$, so $d_1 = \dots = d_n = 0$ and $d_{n+1} = 2$, and write
$x = 2 \cdot 3^{-n-1} + y$ with $y = \sum_{i \ge n+2} d_i 3^{-i}$. Since
$2c_n = \frac{5}{3} \cdot 3^{-n}$ and $\sum_{i \ge n+2} 2 \cdot 3^{-i} = 3^{-n-1}$,
$$l(x) = \tfrac{5}{3} \cdot 3^{-n} - 2 \cdot 3^{-n-1} - y = 3^{-n} - y
= 2 \cdot 3^{-n-1} + \sum_{i \ge n+2} (2 - d_i) 3^{-i}.$$
So $l$ replaces the digits after position $n + 1$ by their complements, and maps $C_n$ onto
$C_n$. Hence $l$ is an involution of $C$, $c(l(x)) = c(x)$, and
$|l(x) - c(x)| = |x - c(x)|$, which gives $a^-(l(x)) = a^-(x)$; for $x = 0$ this is trivial. The map
$l$ is continuous on each of the open sets $C_n$, where it is affine, and at $0$, because it maps
$C_n$ into $[0, 3^{-n}]$. A continuous involution is a homeomorphism.

For $x \in C$ let $\Omega(x)$ be the set of points obtained from $x$ by applying $u$ and $l$
finitely many times, in any order.

*Claim 2: $\Omega(x)$ is dense in $C$ for every $x \in C$.* With the digits $d_i$ of a point of $C$
as above and $d_0 = 0$, let $e_i = 1$ if $d_i \ne d_{i-1}$ and $e_i = 0$ otherwise, for $i \ge 1$.
The sequence $(e_i)$ determines the digits, every sequence in $\{0, 1\}$ arises, and two points of
$C$ have the same first $k$ digits if and only if they have the same $e_1, \dots, e_k$. Replacing
all digits from position $j$ on by their complements changes $e_j$ and no other $e_i$. So $u$
changes exactly $e_1$. If $x \ne 0$ and $m$ is the least index with $e_m = 1$, then $m$ is the
position of the first digit $2$ of $x$, and $l$ changes exactly $e_{m+1}$; if $x = 0$, all $e_i$
are $0$ and $l$ changes nothing.

Fix $k \ge 1$. Say that $y \approx_k y'$ if $y'$ arises from $y$ by finitely many applications of
$u$ and $l$, each of which changes only entries among $e_1, \dots, e_k$. Since $u$ and $l$ are
involutions, this is an equivalence relation, and $y \approx_k y'$ implies $y \approx_{k+1} y'$. We
show by induction on $k$ that every $y \in C$ satisfies $y \approx_k y^{(k)}$, where $y^{(k)}$ has
$e_1 = \dots = e_k = 0$ and the same $e_i$ as $y$ for $i > k$. For $k = 1$, apply $u$ if
$e_1(y) = 1$. Suppose the statement holds for $k$, and let $y \in C$. By hypothesis
$y \approx_k y^{(k)}$. If $e_{k+1}(y) = 0$, then $y^{(k)} = y^{(k+1)}$. Otherwise let $w$ be the
point with $e_1 = \dots = e_{k-1} = 0$, $e_k = 1$, and the same $e_i$ as $y$ for $i > k$. Then
$w^{(k)} = y^{(k)}$, so $y \approx_k w$. In $w$ the least index of an entry $1$ is $k$, so $l$
changes only $e_{k+1}$ of $w$, which becomes $0$. So $l(w)^{(k)} = y^{(k+1)}$, and by hypothesis
$l(w) \approx_k y^{(k+1)}$. Hence $y \approx_{k+1} w \approx_{k+1} l(w) \approx_{k+1} y^{(k+1)}$.

Consequently $\Omega(x)$ contains every point whose $e$-sequence agrees with that of $x$ beyond some
position $k$: both points are $\approx_k$-equivalent to the same point. A nonempty open subset of
$C$ contains all points with some prescribed first $k$ digits, that is, with prescribed
$e_1, \dots, e_k$, and one of them has the same $e_i$ as $x$ for $i > k$. So $\Omega(x)$ meets every
nonempty open subset of $C$.

### The lemma

*Lemma. Let $(J_i)_{i \in I}$ be a countable family of local curves, each for a subset of $D$, and
let $(\kappa_j)_{j \in I'}$ be a countable family of composants of $K$. Let $Y \subseteq K$ contain
$D$, and suppose that every point of $K \setminus Y$ lies on some $J_i$ or in some $\kappa_j$. If
$Y = \bigcup_{n \in \mathbb{N}} A_n$ with the sets $A_n$ pairwise disjoint and closed in $Y$, then
$Y = A_m$ for some $m$.*

Put $N = \bigcup_i J_i \cup \bigcup_j \kappa_j$, so that $K \setminus Y \subseteq N$. Let $G_n$ be
the closure of $A_n$ in $K$; since $A_n$ is closed in $Y$, $A_n = G_n \cap Y$. Let $Z$ be the union
of the sets $G_n \cap G_{n'}$ with $n \ne n'$, and $U = K \setminus \bigcup_n G_n$. A point of $Y$
in $G_n \cap G_{n'}$ would lie in $A_n \cap A_{n'}$, so $Z \cap Y = \emptyset$; and $U \cap Y =
\emptyset$, because $Y = \bigcup_n A_n \subseteq \bigcup_n G_n$. Hence $Z \cup U \subseteq N$, and
$Z$ is disjoint from $D \subseteq Y$.

*Step 1: a meagre set of bad columns.* For $n \ne n'$ and $i \in I$ let $P_{n n' i}$ be the set of
$x \in C$ such that the column $\{x\} \times [-1, 1]$ meets $J_i \cap G_n \cap G_{n'}$. For $j \in I'$
let $Q_j$ be the set of $x \in C$ whose column meets $\kappa_j$. We show that each $P_{n n' i}$ is
nowhere dense in $C$ and each $Q_j$ is meagre in $C$.

Let $J = J_i$ be formed by $f < g$ on $[a, b]$, a local curve for $\delta \subseteq D$, and let
$B = G_n \cap G_{n'}$, a compact set disjoint from $D$. Since $J \subseteq \mathbb{R} \times (-1, 1)$,
the set $P_{n n' i}$ is the projection of the compact set $J \cap B$ to the first coordinate, so it
is closed in $C$ and contained in $C \cap [a, b]$. Suppose that it contains a nonempty open subset
$O$ of $C$. Then $O \subseteq C \cap (a, b)$, as $a, b \notin C$, so for $x \in O$ the curve $J$
meets the column of $x$ exactly in $(x, f(x))$ and $(x, g(x))$. Hence $O = O_f \cup O_g$, where
$O_f = \{x \in O : (x, f(x)) \in B\}$ and $O_g = \{x \in O : (x, g(x)) \in B\}$ are closed in $O$,
by continuity of $f$ and $g$. If $O_f$ has empty interior in $O$, then $O \setminus O_f$ is dense in
$O$ and contained in the closed set $O_g$, so $O_g = O$. So one of $O_f$, $O_g$, say $O_f$,
contains a nonempty open subset $O'$ of $C$. By the definition of a local curve, some $x \in O'$
has $(x, f(x)) \in \delta \subseteq D$. Then $(x, f(x)) \in B \cap D = \emptyset$, a contradiction.
The case of $O_g$ is the same with $g$ in place of $f$.

Let $\kappa = \kappa_j$. Since $K$ is compact, second countable and Hausdorff,
[$\kappa$ is the union of countably many proper compact connected subsets of $K$](../../theorems/composants-countable-compact-union.md),
and each of them is
[nowhere dense, because $K$ is indecomposable](../../theorems/indecomposable-subcontinua-nowhere-dense.md).
So $\kappa$ is meagre in the compact Hausdorff space $K$, and by the Baire category theorem it has
empty interior in $K$. Let $P$ be one of these compact sets, and let $Q(P)$ be the set of $x \in C$
whose column meets $P$. It is the projection of the compact set $P \cap (\mathbb{R} \times [-1, 1])$
to the first coordinate, so it is closed in $C$. If $x \in Q(P)$, the proper subcontinuum $L_x$
meets $\kappa$, so $L_x \subseteq \kappa$; in particular the column of $x$ lies in $\kappa$. Suppose
that $Q(P)$ contains a nonempty open subset $O = C \cap V$ of $C$, with $V$ open in $\mathbb{R}$.
Then $O \times (-1, 1) = K \cap (V \times (-1, 1))$ is a nonempty open subset of $K$ contained in
$\kappa$, a contradiction. So $Q(P)$ is nowhere dense in $C$, and $Q_j$, the union of the countably
many sets $Q(P)$, is meagre in $C$.

*Step 2: good arcs.* Let $R$ be the complement in $C$ of the union of all the sets $P_{n n' i}$ and
$Q_j$. These are countably many, so $R$ is comeagre in $C$. Let $x \in R$. We show that
$L_x \cap Z = \emptyset$ and that $L_x \cap U$ is countable.

The arc $L_x$ misses every $\kappa_j$: otherwise the proper subcontinuum $L_x$ would lie in
$\kappa_j$, its column would meet $\kappa_j$, and $x \in Q_j$. The arc $L_x$ meets
$\mathbb{R} \times (-1, 1)$ only in its column, and each $J_i$ lies in $\mathbb{R} \times (-1, 1)$
and meets the column in at most two points. So $L_x \cap N$ lies in the column and is countable,
and so is $L_x \cap U$, since $U \subseteq N$. A point of $L_x \cap Z$ would lie in $N$, hence on
the column and on some $J_i$, and also in some $G_n \cap G_{n'}$ with $n \ne n'$; then
$x \in P_{n n' i}$. So $L_x \cap Z = \emptyset$.

*Step 3: each good arc lies in one $G_n$.* Let $x \in R$. The sets $G_n \cap L_x$, $n \in \mathbb{N}$,
and the singletons $\{t\}$, $t \in U \cap L_x$, form a countable family of closed subsets of the
plane. They are pairwise disjoint, because $L_x \cap Z = \emptyset$ and $U$ misses every $G_n$, and
their union contains $L_x$, because $K = U \cup \bigcup_n G_n$. The arc $L_x$ is compact and
connected, so by [Sierpiński's theorem](../../theorems/sierpinski-theorem.md) it meets at most one
member of this family. Being nonempty and covered by the family, it lies in exactly one member,
which is not a singleton, as $L_x$ has more than one point. So $L_x \subseteq G_{n(x)}$ for some
$n(x)$, which is unique because $L_x$ is nonempty and misses $Z$.

*Step 4: the arcs along an orbit lie in one $G_m$.* The finite compositions of $u$ and $l$ are
countably many homeomorphisms $h$ of $C$, and each $h^{-1}(R)$ is comeagre. So their intersection is
comeagre, and it is nonempty by the Baire category theorem in the compact Hausdorff space $C$. Pick
$x$ in it; then $\Omega(x) \subseteq R$. Let $y \in \Omega(x)$. By Claim 1, $a^+(y)$ lies in
$L_y \subseteq G_{n(y)}$ and in $L_{u(y)} \subseteq G_{n(u(y))}$. If $n(y) \ne n(u(y))$, then
$a^+(y) \in L_y \cap Z$, which is empty. So $n(u(y)) = n(y)$, and in the same way, with $a^-(y)$,
$n(l(y)) = n(y)$. By induction on the number of applications of $u$ and $l$, $n(y) = n(x)$ for
every $y \in \Omega(x)$. Put $m = n(x)$.

*Step 5: conclusion.* The set $\Omega(x)$ is dense in $C$ by Claim 2, so $\Omega(x) \times [0, 1]$ is
dense in $C \times [0, 1]$. Since $\Phi$ is continuous and maps $C \times [0, 1]$ onto $K$,
$$K = \Phi\bigl(\overline{\Omega(x) \times [0, 1]}\bigr) \subseteq
\overline{\Phi(\Omega(x) \times [0, 1])} = \overline{\bigcup_{y \in \Omega(x)} L_y} \subseteq G_m,$$
as $G_m$ is closed. Hence $A_m = G_m \cap Y = Y$, which proves the lemma.

### The partition of $M$

Let $M = \bigcup_n F_n$ with the sets $F_n$ pairwise disjoint and closed in $M$, and let $G_n$ be the
closure of $F_n$ in $K$, so that $G_n \cap M = F_n$. Each point of $M$ lies in exactly one $F_n$,
hence in exactly one $G_n$. The sequence $(G_n)$ is $(G_{\alpha, n})$ for some $\alpha < \omega_1$.

*An extra point is not chosen at stage $\alpha$.* An extra point $z_\alpha$ would be a point of $M$
lying in none or in at least two of the sets $G_n$.

*The set $Y$.* Let $Y = D \cup A_\alpha \cup \{z \in K : z \text{ is free at stage } \alpha\}$. Every
point of $Y$ lies in exactly one $G_n$: the points of $D \cup A_\alpha$ lie in $M$, and the free
points do so because no extra point is chosen at stage $\alpha$. So the sets $G_n \cap Y$ are
pairwise disjoint, closed in $Y$, and cover $Y$. The set $Y$ contains $D$, and a point of
$K \setminus Y$ is not free, so it lies on a curve $J_\beta$ with $\beta < \alpha$, a local curve
for $\delta_\beta \subseteq D$, or in a composant $\kappa(r)$ with $r \in A_\alpha$. These are
countably many curves and composants. By the lemma, $Y \subseteq G_m$ for some $m$.

*$M \subseteq Y$.* The set $D$ and the points chosen at stages up to $\alpha$ lie in
$D \cup A_\alpha$. A point chosen at a stage $\gamma > \alpha$ lies outside $D$, outside the curves
$J_\beta$ with $\beta < \gamma$, and outside the composants of the points chosen at stages before
$\gamma$, among them all points of $A_\alpha$. So it is free at stage $\alpha$.

Hence $M \subseteq G_m$, and $F_m = G_m \cap M = M$. $\blacksquare$

Since [σ-connected spaces are connected](../../theorems/sigma-connected-implies-connected.md), this
gives a second proof that $M$ is connected.
