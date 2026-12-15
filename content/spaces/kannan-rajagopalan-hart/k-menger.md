---
value: false
status: lean
lean: TopologyByExample.Kannan.not_kMenger
---
In $T_n$ let $D_n$ consist of one child of the root with tag one in each row.
Every subset of $D_n$ is closed. The tree condition in its complement
holds because the ultrafilters concentrate on tag zero, and the cones
required by the adjacent trees start at depth at least two. Neither end
requires the inclusion of this particular tree.

For each $n\in\mathbb N$ take all open sets meeting $D_n$ in a finite set.
These form a $k$-cover. Indeed, a compact set $K$ meets the closed discrete
set $D_n$ in a finite set, so the complement of $D_n\setminus K$ is a
member containing $K$.

Any finite selection from the $n$th cover misses some $x_n\in D_n$.
But $x_n\to+\infty$, so the sequence together with its limit forms a
compact set contained in none of the selected open sets. $\blacksquare$
