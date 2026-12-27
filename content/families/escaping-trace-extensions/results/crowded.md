---
name: 'A closed discrete continuum of escaping limits'
order: 46
status: lean
lean: TopologyByExample.EscapingTraces.Data.continuum_limits
---
## Statement

If $X$ is a countable Hausdorff space with no isolated points,
then $Y$ has a closed discrete subset of size $\mathfrak c$.

## Proof

*A binary tree.* Enumerate $X$ as $(x_n)$. Start with one
nonempty basic open set. Inside each basic open chosen at level
$n$, take two disjoint nonempty basic opens with closures missing
$x_n$. Indeed, after removing $x_n$ the open set still contains
two distinct points, since there are no isolated points. Choose
disjoint neighbourhoods of these two points and $x_n$, and then
refine at the two points.

*Limits along branches.* Each branch gives nested nonempty basic
opens $B_n$. Their finite intersections contain nonempty basic
opens, so at each stage $k$ one can choose an integer
$r_k\in\bigcap_{n\le k} A_{B_n}$ larger than all earlier choices.
Here we use almost inclusion of the traces and infinitude of the
trace of a nonempty basic open.

Some $F_i$ contains infinitely many of these integers. For every
$n$, the infinitude of $A_{B_n}\cap F_i$ forces $B_n\in p_i$.
This ultrafilter cannot converge to any $x_n$, since
$x_n\notin\overline{B_{n+1}}$. We have obtained an escaping
index. Distinct branches give distinct indices since branches
that split would require the same ultrafilter to contain two
disjoint sets.

*Closedness.* Select one such $z_i$ per branch. These points are
discrete by the tails. For $x_n$ choose a basic open avoiding all
the closures at level $n+1$, possible since the level is finite.
Its patch misses every selected $z_i$, since each corresponding
ultrafilter contains one of the opens at that level. Unselected
limits have tails disjoint from the selected set and integers
are isolated. Thus the selected set is closed. $\blacksquare$
