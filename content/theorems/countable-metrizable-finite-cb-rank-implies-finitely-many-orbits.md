---
name: 'Countable metrizable spaces of finite Cantor-Bendixson rank have finitely many orbits'
kind: implication
hypotheses: [countable, metrizable, finite-cantor-bendixson-rank]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.CountableRank.finitelyManyOrbits
---
## Statement

Every [countable](../properties/countable.md) [metrizable](../properties/metrizable.md) space of [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

Let $X$ be such a space. Metrizable spaces are completely regular, and
[countable completely regular spaces are zero-dimensional](countable-completely-regular-implies-zero-dimensional.md), so every point has
arbitrarily small clopen neighbourhoods. Let $X^{(k)}$ be the $k$-th derived set, so $X^{(n)} = \emptyset$ for some $n$.
A *type* is a pair $(P, m)$ of a subset $P$ of $X$ and a point $m \in P$. A clopen neighbourhood $C$ of $x$ has this type if
there is a homeomorphism $C \to P$ taking $x$ to $m$. We prove the following by induction on $k$.

*Claim. There is a finite set $J_k$ of types such that every neighbourhood of every point of $X \setminus X^{(k)}$ contains a
clopen neighbourhood of that point whose type is in $J_k$.*

For $k = 0$ there are no such points. Assume the claim for $k$. The types in $J_k$ serve for the points outside $X^{(k)}$, so
let $x \in X^{(k)} \setminus X^{(k+1)}$ and let $V$ be a neighbourhood of $x$. We may shrink $V$ so that
$V \cap X^{(k)} = \{x\}$. Choose a decreasing neighbourhood base $U_0 \supseteq U_1 \supseteq \cdots$ of $x$ consisting of clopen
subsets of $V$. The set $U_0 \setminus \{x\}$ is countable, and each of its points $z$ lies in a clopen shell
$U_l \setminus U_{l+1}$ and has arbitrarily small clopen neighbourhoods with types in $J_k$. Go through the points $z$ one at a
time. If $z$ is not yet covered, choose such a neighbourhood inside its shell and disjoint from the finitely many clopen sets
already chosen. This gives a partition of $U_0 \setminus \{x\}$ into countably many clopen pieces, each homeomorphic to $P$ for some
$(P, m) \in J_k$. We assign one such type to each piece, and the *level* of a piece is the index $l$ of its shell.

Only the following is used about the levels: every neighbourhood of $x$ contains all pieces of sufficiently large level, and for
each $N$ the point $x$ together with the pieces of level at least $N$ is a neighbourhood of $x$. This remains true if the
levels $l$ are replaced by levels $l'$ such that $l' \to \infty$ exactly when $l \to \infty$. If we discard all pieces of level less
than some $N$, the point $x$ and the remaining pieces form a smaller clopen neighbourhood of $x$. For a large $N$ and a suitable
new choice of levels, each type in $J_k$ follows one of three patterns:

* no piece has this type;
* exactly one piece on each level has this type;
* infinitely many pieces on each level have this type.

To see this, fix a type. If infinitely many levels $l_0 < l_1 < \cdots$ contain infinitely many pieces of the type, give the new level
$i$ to the pieces of this type whose old level is in $(l_{i-1}, l_i]$, where $l_{-1} = -1$. This is the third pattern, and it
also arises in this way after discarding the pieces of small level. Otherwise, from some level on, every level contains finitely many pieces
of the type. If there are finitely many of these pieces altogether, a larger $N$ removes them all. Since $J_k$ is finite, we can
fix one $N$ that is large enough for all types, and we discard the pieces of level less than $N$. If infinitely many pieces of the type remain and each
level contains finitely many of them, number them $0, 1, 2, \ldots$ and take the numbers as the new levels. In each case the new
levels of the pieces of one type tend to infinity exactly when the old ones do. Since there are finitely many types, the same
holds for all pieces together.

So $V$ contains a clopen neighbourhood $C$ of $x$ of this form, described by a function $c$ from $J_k$ to the three patterns. Suppose
that $D$ is such a neighbourhood of a point $y$ with the same function $c$. The pieces of $C$ and $D$ are countable in number, so
there is a bijection between them that preserves types and levels. Corresponding pieces are homeomorphic. Combining
homeomorphisms between them and sending $x$ to $y$ gives a bijection $C \to D$. It is continuous at the points of the
pieces, which are open, and at $x$ because levels are preserved. The same holds for its inverse. Thus $C$ and $D$ are
homeomorphic by a map that takes $x$ to $y$. For each of the finitely many functions $c$ that occur, add to $J_k$ one such
neighbourhood with its central point. This gives $J_{k+1}$ and proves the claim.

Take $J = J_n$, which serves for all points of $X$. For each $x$ there is a type in $J$ that occurs among the clopen neighbourhoods
of $x$ inside every neighbourhood of $x$. Otherwise each type in $J$ is missing inside some neighbourhood of $x$, and
the intersection of these finitely many neighbourhoods contradicts the claim. Choose such a type $j(x)$. Let $x \neq y$ with
$j(x) = j(y)$. There are disjoint clopen neighbourhoods $C$ of $x$ and $D$ of $y$ of this type, and a homeomorphism $C \to D$ that takes
$x$ to $y$. Exchanging $C$ and $D$ by this homeomorphism and its inverse and fixing all other points gives a homeomorphism of $X$ taking
$x$ to $y$. So $X$ has at most $|J|$ orbits. $\blacksquare$
