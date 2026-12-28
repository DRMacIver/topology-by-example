---
name: Finite discrete covers and Cantor–Bendixson rank
kind: general
concerns: {properties: [t0, finite-cantor-bendixson-rank]}
status: lean
lean: TopologyByExample.finiteRank_of_finite_discrete_cover
---
## Statement

A [T₀](../properties/t0.md) space covered by finitely many discrete
subspaces has [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md).

## Proof

Let the discrete pieces be $D_i$, and fix $x$. First choose an open
neighbourhood of $x$ meeting $\overline{\{x\}}$ only in $x$. Indeed,
for each piece meeting $\overline{\{x\}}\setminus\{x\}$ pick a point
$y$ of this intersection. An open set isolating $y$ in its piece
necessarily contains $x$. Removing $\overline{\{y\}}$ gives an open
neighbourhood of $x$ by T₀ and excludes the entire piece. Intersect these
finitely many neighbourhoods.

Put $S(x)=\{i:x\in\overline{D_i}\}$. Choose a piece $D_j$ containing
$x$ and shrink the neighbourhood to an open set $V$ meeting $D_j$ only
in $x$. Then $V\cap\overline{D_j}\subseteq\overline{V\cap D_j}=
\overline{\{x\}}$, so $V\cap\overline{D_j}=\{x\}$. Shrink $V$ further
to miss the closures of all pieces with indices outside $S(x)$.
Every $y\in V\setminus\{x\}$ now satisfies $S(y)\subsetneq S(x)$.

Inductively, every point $x$ remaining after $k$ derivatives satisfies
$k\le |S(x)|$. Indeed, if $x$ survives another derivative, some other
point of $V$ survived the previous $k$. The number of pieces bounds
$|S(x)|$, so the derivatives eventually become empty. $\blacksquare$
