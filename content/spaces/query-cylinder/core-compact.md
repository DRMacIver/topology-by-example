---
value: true
status: lean
lean: instance
---
*Words at intermediate heights.* Fix $p\in P$ and rationals $r<s$.
There are arbitrarily deep words $x$ with $p\in S_x$ and
$r<h(x)<s$. To see this, choose $r<t<s$ rational. If $T_n(p,t)=0$
for arbitrarily large $n$, take a label $i$ with $a_i=t$ and
$t<b_i<s$. At every such $n\ge i$, the word $(p|n,i)$ is permanent.
Otherwise take $i$ with $c_i=t$ and $r<b_i<t$. At all sufficiently
large $n$ the third support condition holds for $(p|n,i)$.

*Shrinking the bound.* We show $B(U,r,F)\ll B(U,s,F)$ in the sense of
[core-compactness](../../properties/core-compact.md). Take an open cover
of $B(U,s,F)$. For each $p\in U$ choose a word $x=(p|n,i)$ as above
with $n$ large enough that $x\notin F$ and $[p|n]\subseteq U$.
Then $x\in B(U,s,F)$. Choose a basic neighbourhood $B(V,c,G)$ of $x$
inside a member of the cover. Since $p\in S_x\subseteq V$ there is
a cylinder $[p|m]\subseteq V$, with $m$ greater than every depth
in $G$.

Every $y\in B(U,r,F)$ of depth at least $m$ whose support meets
$[p|m]$ belongs to this cover member. Indeed $S_y$ lies inside a
cylinder of length at least $m$ meeting $[p|m]$, hence is contained
in $V$. Also $h(y)<r<h(x)<c$ and $y\notin G$.

Finitely many of the cylinders cover $U$ by compactness. The associated
cover members cover every sufficiently deep point of $B(U,r,F)$, since
each support is nonempty and contained in $U$. The finitely many
remaining points require only finitely many additional members.
A point inside $B(U,s,F)$ remains inside after decreasing $s$ slightly,
so this proves core-compactness. $\blacksquare$
