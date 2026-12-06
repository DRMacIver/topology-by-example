---
value: true
status: lean
lean: instance
---
## Proof

The two sheets are connected copies of $B$ and intersect away from $p_0,p_1$,
so their union is connected. Let $C\subseteq X$ be a connected set with at
least two points. The only fibre of $\pi$ with more than one point is
$\{p_0,p_1\}$, and each sheet contains just one of these two points, so the
fibre is discrete. Thus $\pi(C)$ is connected and has at least two points.

Write $a_n$ for the marked vertices of $B$ and $\mathcal U$ for its defining
ultrafilter. By the [marked-vertex argument for the bridge tree](../bridge-tree-point/biconnected.md),
the indices $n$ with $a_n\in\pi(C)$ belong as a set to $\mathcal U$.
For two such connected sets the two index sets intersect. Each marked vertex
differs from $p$, so its fibre is a singleton. The two connected sets
therefore meet in $X$. This rules out a partition into two connected sets each
containing at least two points. $\blacksquare$
