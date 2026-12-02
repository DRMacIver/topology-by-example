---
value: true
status: lean
lean: TopologyByExample.LongLexicographicProduct.instWeaklyLocallyCompactSpace
---
[Every nonempty subset of $L$ with an upper bound has a least upper bound](results/conditionally-complete.md),
and every nonempty subset $S$ with a lower bound has a greatest lower bound, namely the least
upper bound of the set of lower bounds of $S$, which contains $(0,m)$ and is bounded above by any
element of $S$.
So [every closed interval of $L$ is compact](../../theorems/conditionally-complete-order-compact-intervals.md).
Every subset of $L^*$ has a least upper bound and a greatest lower bound, so by the same theorem
$L^*=[(0,m),\infty]$ is compact.

Let $(p,q)\in L\times L^*$ and let $p=(\alpha,x)$. The point $p$ lies in the open ray
$\{s : s<(\alpha+1,m)\}$, which is contained in the compact interval $[(0,m),(\alpha+1,m)]$.
So $(p,q)$ has the compact neighbourhood $[(0,m),(\alpha+1,m)]\times L^*$. $\blacksquare$
