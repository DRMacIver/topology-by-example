---
name: Branches
order: 7
status: lean
lean: TopologyByExample.SequentialBridgeTree.branch_family
---
## Statement

Every vertex has a *root* in $I$: the root of the apex $a_r$ is $r$, and the root of
a child of a vertex $w$ is the root of $w$. For $r\in I$ let $T_r$ be the set of
vertices with root $r$ other than $a_r$. Each $T_r$ is nonempty and open, and
$T_r\cap T_{r'}=\varnothing$ for $r\ne r'$.

## Proof

Each non-apex vertex is a child of exactly one vertex, introduced at an earlier
stage, so the root is well defined by induction on the stage. The only apex with
root $r$ is $a_r$, so $T_r$ is the set of non-apex vertices with root $r$. Sets
$T_r$ with distinct indices are disjoint, since a vertex has only one root. The set
$B$ is nonempty, as it contains the point with every value $0$, so $a_r$ has a
child, and this child lies in $T_r$.

To see that $T_r$ is open, let $w$ be a vertex and let $x_n\in B$ converge to
$x\in Y$ with $r_w(x)\in T_r$. We show that $w$ has root $r$. If $x=p$ then
$r_w(x)=w\in T_r$. The case $x=e_i$ cannot occur, since $r_w(e_i)=a_i$ is an apex.
If $x\in B$ then $r_w(x)$ is a child of $w$ with root $r$, so $w$ has root $r$ (here
$w$ may be $a_r$ itself). In each case $w$ has root $r$, so every $r_w(x_n)$, a
child of $w$, is a non-apex vertex with root $r$ and lies in $T_r$.
$\blacksquare$
