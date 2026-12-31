---
name: Avoiding prescribed first coordinates on a planar compactum
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.FineSquares.avoid_part
---
## Statement

Use the maximum norm on $\mathbb R^2$. Suppose the
[compact](../properties/compact.md) set $K$ admits finite covers by
pairwise disjoint open squares of arbitrarily small side length,
all of the same size in each cover and with sides parallel to the
axes. Let $L\subseteq K$ be compact and $U$ an open neighbourhood
of $L$. Write $\pi$ for the first projection.

For every continuous $b\colon\mathbb R^2\to\mathbb R$ and
$\varepsilon>0$, there is an isotopy $H_t$ of the plane from the
identity, fixing the complement of $U$ throughout, with
$\lVert H_t(x)-x\rVert_\infty<\varepsilon$ for every $x$ and $t$,
such that
$$
x\in K,\quad \pi(H_1(x))=b(x)
\quad\Longrightarrow\quad
x\notin L\ \text{ and }\ H_t(x)=x\ \text{ for all }t.
$$
Both $H_t(x)$ and $H_t^{-1}(x)$ depend continuously on $(t,x)$.

## Proof

Take a cover of side length less than $\varepsilon$, so fine that
every square meeting $L$ has closure in $U$. Keep just those squares
meeting $L$. Each meets $K$ in a compact set, since the other squares
of the original family cover the complement of that piece in $K$.
We shall obtain strict inequality of the two coordinates throughout
each selected piece.

Consider one selected square $B$ of side $2r$. Cover $K\cap B$ by
a second family of disjoint open squares, with closures in $B$,
so small that $|b(x)-b(q)|<r/2$ for every $x$ in a square with
centre $q$. This uses compactness of $K\cap B$ and uniform continuity
of $b$ on the closure of $B$. Again each piece is compact.

Move the finitely many centres by a homeomorphism $\varphi$ fixing
the complement of $B$, achieving
$$
|\pi(\varphi(q))-b(q)|>r/2.
$$
Indeed, place them one at a time. There is an open set of possible
targets in $B$ for each centre. Avoid the previously placed points
and join the current point to its target by a polygonal path in
the punctured square. A finite succession of local translations
along that path suffices.

By continuity the last inequality persists with $\varphi(q)$
replaced by $\varphi(y)$ for $y$ sufficiently close to $q$. In
each small square first compress its compact piece into that
neighbourhood by a homeomorphism fixed outside the square. One
can reparametrise the distance from the centre by an increasing
piecewise linear homeomorphism fixing the radius of the square.
Following these compressions by $\varphi$ gives a homeomorphism
$g$ fixed outside $B$ with $\pi(g(x))\ne b(x)$ on $K\cap B$.

For $0<t\le1$, conjugate $g$ by the dilation of ratio $t$ about
the centre of $B$, shrinking its support into the corresponding
closed square of side $2rt$. The maps and their inverses move points
by at most $2rt$, so this gives an isotopy starting at the identity.
Compose these isotopies for the finitely many selected squares.
Each preserves its own square and fixes all the others, giving
the displacement bound and the conclusion. $\blacksquare$
