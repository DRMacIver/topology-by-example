---
value: false
status: lean
lean: TopologyByExample.QuasiMoore.not_quasiMetrizable
---
Suppose $d$ were compatible. At every node $s$ choose $k(s)$ with
$d(b_s,c_{s,k(s)})<1/(|s|+1)$, using convergence of the leaves.
Recursively set $f(i)=k(f|i)+1$. The nodes $b_{f|i}$ converge to $a_f$.
By the triangle inequality $d(a_f,c_{f|i,k(f|i)})$ tends to zero as well.
Yet $B_0(a_f)$ misses every one of those leaves. $\blacksquare$
