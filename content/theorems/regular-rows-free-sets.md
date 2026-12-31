---
name: A single free set can be as large as every member of a short increasing list of cardinals
kind: general
concerns: {properties: [locally-countable, countable-spread]}
status: lean
lean: TopologyByExample.Independence.free_above_rows
---
## Statement

Let $\kappa$ be infinite and let $F$ assign to each $x\in X$ at most
$\kappa$ forbidden neighbours. Let $(\mu_j)_{j\in J}$ be a strictly
increasing well-ordered list of cardinals with $|J|\leq\kappa$ and
$\kappa^+\leq\mu_j<|X|$. There is one free set $D\subseteq X$ of size
at least $\mu_j$ for every $j$. Here free means $y\notin F(x)$ for all
distinct $x,y\in D$.

## Proof

For each $j$ put $\rho_j=\mu_j^+$. Obtain a free set $B_j$ of size
$\rho_j$ as follows. Take a maximal partial colouring of $X$ with
$\kappa^+$ colours whose colour classes are free. The domain has size
$|X|$, since otherwise some point lies outside it and all outgoing
neighbours of its points. That point can take a colour absent from
its own forbidden set. By regularity of $\rho_j>\kappa^+$ some colour
class has size at least $\rho_j$. Take a subset of size $\rho_j$.

From each $B_j$ delete all earlier $B_i$ and their forbidden neighbours.
These deletions cost at most $\mu_j$ points, so the remaining row
$G_j$ still has size $\rho_j$. Edges between different rows now point
only towards earlier rows.

In order of the rows, partition a subset of each $G_j$ into
$\kappa^+$ columns of size $\rho_j$. To do so, for $x\in G_j$ bound
the column indices of its forbidden neighbours in all earlier rows by
a strict upper bound below $\kappa^+$. This is possible by regularity.
A single upper bound applies to $\rho_j$ points by another use of
regularity of $\rho_j$. Split these points into the required columns.

Choose a column above all the row bounds, possible since there are
at most $\kappa$ rows. Its union across the rows has no forbidden edges
even towards earlier rows, so is free and has the desired size. $\blacksquare$
