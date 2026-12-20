---
value: true
status: lean
lean: TopologyByExample.CylinderHeights.kMenger
---
Fix a sequence of $k$-covers $\mathcal U_m$. At each turn $m$ prepare
finite replies for every triple $(n,r,A)$ with $n\in\mathbb N$,
$r\in\mathbb Q\cap(0,1)$ and $A$ a finite subset of $M$.

For a tuple in $B^n$, choose a surviving point above height $r$ over
each coordinate. Adjoin to these points one horizontal slice at a
height above $r$ in each cylinder labelled by $A\cup\{\infty\}$.
Each slice is a copy of $\beta\mathbb N$, so the resulting compact
set lies in a member $U$ of $\mathcal U_m$.

Let $W_U$ be the interior in $B$ of the set of columns over which
$U$ contains every surviving point below height $r$. By the product
and lower-ray topologies $W_U$ contains the tuple's coordinates
and $(A\cup\{\infty\})\times\beta\mathbb N$. Compactness of $B^n$
gives a finite reply of such $U$ with the sets $W_U^n$ covering $B^n$.
For each of these $U$ the labels $x$ satisfying
$\{x\}\times\beta\mathbb N\subseteq W_U$ form an open neighbourhood
of $\infty$, since the complementary projection of $B\setminus W_U$
is compact and closed. By [concentration](results/concentration.md),
only countably many labels in $M$ fail this condition for any of
the finitely many $U$. Call their union of exceptions $L(m,n,r,A)$.

Choose a countable $D'\subseteq M$ containing $L(m,n,r,A)$ whenever
$A\subseteq D'$ is finite. Start with the empty set and at each step
adjoin the exceptions for all $m,n,r$ and finite subsets of the current
set. The union after countably many steps works by finiteness of $A$.
Schedule all triples $(n,r,A)$ with $A\subseteq D'$ finite, taking
the prepared reply for the scheduled triple on each turn.

Any compact $K$ meets only [finitely many columns](results/projection.md)
outside the cylinders labelled by $M$, say $n$ columns. Its projection
onto $H$ is closed and has size at most $\mathfrak c$, so is
[finite](results/labels-large.md). Take $A$ to be the intersection
of this projection with $D'$. Choose $r<1$ rational strictly above
every height in $K$ by compactness and the cover by such lower rays.
At the turn for $(n,r,A)$ some $W_U$ contains the base points of the
$n$ exceptional columns. For every other column meeting $K$ the label
is either in $A$ or outside $D'$ and hence outside the exceptions.
Its base point also belongs to $W_U$, so $K\subseteq U$. $\blacksquare$
