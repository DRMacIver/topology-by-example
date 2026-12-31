---
name: Lifting $\alpha$-properties along local coordinates
kind: general
concerns:
  properties: [alpha-1, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.of_local_coordinate
---
## Statement

Let $\alpha_k$ be one of the properties [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md),
and suppose $Y$ has it. For each
$x\in X$, suppose there are a continuous map $f:X\to Y$ and
decreasing neighbourhoods $B_n$ of $x$ such that each neighbourhood
of $x$ contains $B_n\cap f^{-1}(U)$ for some $n$ and some
neighbourhood $U$ of $f(x)$. The map may depend on $x$.

Then $X$ has $\alpha_k$.

## Proof

Given countably infinite sets $S_i$ converging to $x$, put
$T_i=S_i\cap B_i$. Each row loses only finitely many points.
We first select an infinite subset $A$ of their union satisfying the
required row condition and almost contained in $f^{-1}(U)$ for
every neighbourhood $U$ of $f(x)$.

Call a value *unavoidable* if it belongs to every neighbourhood
of $f(x)$. Include all points of the rows with unavoidable values.
For every other value its fibre meets each row finitely, by continuity
and convergence.

For $\alpha_1$, take a countable set $C$
containing almost all of each image $f[T_i]$ such that
$C\setminus U$ is finite for every neighbourhood $U$ of $f(x)$.
Apply $\alpha_1$ to the infinite images, repeating them if necessary.
Finite images impose no condition, so if all are finite take
$C=\varnothing$. Number $C$ injectively by natural numbers. In row
$i$ also keep every point with value in $C$ numbered above $i$.
Only finitely many avoidable values were lost in that row, hence only
finitely many points. Each $C\setminus U$ is finite, and each of
these values contributes points from only finitely many rows.

For $\alpha_2$, $\alpha_3$ or $\alpha_4$, each row with finite image
already contributes infinitely many points with unavoidable values.
If only finitely many rows have infinite image, include those rows
in full. Otherwise thin each infinite image to an infinite set so
that the resulting sets are pairwise disjoint. To do this, enumerate
the requests for a new point in each row countably many times,
always avoiding the finitely many earlier choices. Apply $\alpha_k$
to the thinned images and lift each selected value to a single point
of its row. The disjointness ensures the required row condition,
and the lifted set has only finitely many points outside $f^{-1}(U)$.

Finally, if $B_n\cap f^{-1}(U)\subseteq V$, all points of $A$
outside $V$ lie outside $f^{-1}(U)$ or in one of the first $n$
rows. Each early row misses $V$ only finitely often. Hence $A$
converges to $x$. The row condition passes from $T_i$ to $S_i$.
$\blacksquare$
