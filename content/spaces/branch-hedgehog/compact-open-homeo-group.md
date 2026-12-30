---
value: false
status: lean
lean: TopologyByExample.BranchHedgehog.not_group
---
## Proof

Inversion is discontinuous at the identity. For each word $w$
let $f_w$ [square the height](finitely-many-orbits.md) on
arm $w$ and fix the rest of the space.

In the compact-open topology these homeomorphisms converge to the
identity as $w$ leaves finite sets of words. Given a compact set $K$ contained in
an open set $U$, let $V$ consist of points whose whole radial
segment to the root lies in $U$. This is open by continuity
of the [radial contraction](contractible.md) and compactness
of its time interval. Each $f_w$ sends $V$ into $U$. The
compact set $K\setminus V$ misses the root, so it is covered
by finitely many open punctured arms. All but finitely many
$f_w$ fix this set.

Now take the branch $h$ with constant digit one and write
$w_n$ for its prefix of length $n$. Put $x_n=a_{w_n}(4/9)$
and $y_n=a_{w_n}(2/3)$. On these arms $q_h$ reads
$\max\{0,2t-1\}$ at height $t$, so
$$
q_h(x_n)=0,\qquad q_h(y_n)=1/3.
$$
Every other coordinate is eventually zero along $(x_n)$.
Thus $x_n$ converges to the root. The compact set consisting
of the root and these points lies in $\{q_h<1/3\}$. Yet
$f_{w_n}^{-1}$ sends $x_n$ to $y_n$, outside this open set,
so the inverses fail to converge to the identity.
$\blacksquare$
