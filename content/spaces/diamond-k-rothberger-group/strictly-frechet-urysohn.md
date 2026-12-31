---
value: true
status: lean
lean: TopologyByExample.Alpha.DiamondGroup.strict
lean_proof: TopologyByExample.Alpha.DiamondGroup.strict required_pos_diamond
---
Suppose $x\in\overline{A_n}$ for every $n$. For each $n$ and each
finite set $D$ of coordinates choose $y_{nD}\in A_n$ agreeing with
$x$ on $D$. Take $T(n,D)$ to be a [code](index.md) for $y_{nD}-x$.

At a [correct prediction](results/prediction.md) every entry for
an old $D$ is old. It vanishes on $D$ already at that stage because
the values on old coordinates never change. The
[row step](results/construction.md) therefore gives a row $M_r$
and finite sets $D_n$ with $M_r(u_n)=y_{nD_n}-x$. These equalities
still hold in the final group.

The unit vectors $u_n$ converge to zero in $P$. By continuity,
$M_r(u_n)+x$ converges to $x$ and its $n$th term belongs to $A_n$.
$\blacksquare$
