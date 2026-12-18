---
value: true
status: lean
lean: instance
---
## Proof

At a successor take a basic neighbourhood. Inside it restrict $(x,s)$
to an open box and finitely many $z_j$ to closed interval neighbourhoods
$W_j$ of their original values. Call a base point feasible if it admits
values in all these intervals.

Choose the auxiliary coordinates described in the definition, avoiding
those restricted by the box. Moving them to their endpoints gives a
continuous map $M$ of the box into itself. At its image only finitely
many inequalities matter for the listed tests. Clamp each original
$z_j$ to the interval specified by these finitely many inequalities
at a variable base point. The resulting functions are continuous and
at the original point give the original values. Hence on a connected
neighbourhood $B$ of the original base point in the box they take
values in $W_j$. Since moving only relaxes the inequalities, $M(B)$
is connected and feasible.

Each feasible point of $B$ joins its image by a segment of auxiliary
coordinates along which the same values in the $W_j$ remain admissible.
The union of these segments with $M(B)$ is connected. Its inverse
image with the restrictions $z_j\in W_j$ is connected too, since the
restricted projection is closed onto the feasible set with connected
fibres. This gives a connected neighbourhood inside the original one.

At a limit the projections still have connected fibres, by taking inverse
limits of the compact connected fibres over a fixed point. Pull back
connected neighbourhoods from earlier stages, since every basic open
set comes from some earlier stage. $\blacksquare$
