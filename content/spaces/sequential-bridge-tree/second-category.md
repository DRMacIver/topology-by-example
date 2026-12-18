---
value: false
status: lean
lean: TopologyByExample.SequentialBridgeTree.isMeagre_univ
lean_proof: "not_not.mpr TopologyByExample.SequentialBridgeTree.isMeagre_univ"
---
The *depth* of a vertex is $0$ for an apex and one more than the depth of its parent for a
child. Let $D_n$ be the set of vertices of depth at most $n$. We show that each $D_n$ is closed
with empty interior. Since the tree is the union of the $D_n$, it is then a countable union of
nowhere dense sets.

*$D_n$ is closed.* Let $x_k\in B$ converge to $x\in Y$ with $r_w(x)\notin D_n$, so
$r_w(x)$ has depth greater than $n$. Every $r_w(x_k)$ is a child of $w$ and has depth
$d+1$, where $d$ is the depth of $w$. If $x=p$ then $d>n$. If $x\in B$ then $d+1>n$.
If $x=e_i$ then $r_w(x)$ is an apex of depth $0$, which is excluded. In the first two
cases $d+1>n$, so $r_w(x_k)\notin D_n$ for all $k$. Hence the complement of $D_n$ is open.

*$D_n$ has empty interior.* Let $V$ be a nonempty open set and $v\in V$. By the
[result on neighbourhoods of vertices](results/vertex-neighbourhoods.md) $V$ contains a child
of $v$. Repeating this $n+1$ times gives a vertex of $V$ of depth at least $n+1$, so
$V\not\subseteq D_n$. $\blacksquare$
