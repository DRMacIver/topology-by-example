---
value: true
status: lean
lean: TopologyByExample.SplitOrdinalCorner.kcSquare
---
Let $K$ be compact. Suppose the first coordinates in $K\cap P$ are
unbounded. For each $a<\omega_1$ choose $(x_a,y_a)\in K\cap P$ with
$x_a>a$. Since $\omega_2$ has cofinality greater than $\omega_1$, there
is a $b<\omega_2$ above every $y_a$. The strip $[0,\omega_1)\times[0,b]$
is closed in the whole space. Its intersection with $K$ is compact,
so its first projection is bounded in $[0,\omega_1)$. This contradicts
the choice of the $x_a$.

Thus $K\cap P$ lies in some closed strip $[0,a]\times[0,\omega_2)$,
so it is compact and closed in $P$. Each corner has a neighbourhood
missing this strip and containing no other corner. Hence $K$ is closed
in the whole space, and its corners are isolated in $K$. It is also
Hausdorff, since $K\cap P$ is open and Hausdorff in $K$ and each of
its points can be separated from every corner.

Now a compact subset of the square lies in the product of its two
compact projections. This product is closed and Hausdorff, so the
subset is closed in the product and hence in the square. $\blacksquare$
