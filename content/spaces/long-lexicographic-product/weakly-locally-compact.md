---
value: true
status: lean
lean: TopologyByExample.LongLexicographicProduct.instWeaklyLocallyCompactSpace
---
## Proof

We show that every point of $L\times L^*$ has a compact neighbourhood.

[Every nonempty subset of $L$ with an upper bound has a least upper bound](results/conditionally-complete.md). Every nonempty subset $S$ of $L$ with a lower bound also has a greatest lower bound: it is the least upper bound of the set of lower bounds of $S$, which is nonempty because it contains $(0,m)$ and is bounded above by any element of $S$. So
[every closed interval of a conditionally complete linear order is compact](../../theorems/conditionally-complete-order-compact-intervals.md), and in particular every closed interval of $L$ is compact. Every nonempty subset $S$ of $L^*$ has a least upper bound: $\infty$ if $S$ contains $\infty$ or has no upper bound in $L$, and otherwise its least upper bound in $L$. It also has a greatest lower bound: $\infty$ if $S=\{\infty\}$, and otherwise the greatest lower bound in $L$ of $S\cap L$. So by the same theorem $L^*=[(0,m),\infty]$ is compact.

Let $(p,q)\in L\times L^*$ and write $p=(\alpha,x)$. The point $p$ lies in the open ray $\{s : s<(\alpha+1,m)\}$ of $L$, which is contained in the compact interval $[(0,m),(\alpha+1,m)]$. So $(p,q)$ has the neighbourhood $[(0,m),(\alpha+1,m)]\times L^*$, which is compact because [a product of nonempty spaces is compact if and only if the factors are](../../theorems/product-compact.md). $\blacksquare$
