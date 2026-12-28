---
value: false
status: lean
lean: TopologyByExample.OrdinalPoles.not_compactOpen
---
Take $K=(\omega_1\times\{0\})\cup\{p_+\}$. Any open cover
member containing $p_+$ leaves at most a compact initial segment
to cover in $K$, so $K$ is compact. Its isolated points
$(\alpha+1,0)$ accumulate at $p_+$, and $p_-\notin K$.

Given any compact $L$, the points of $L$ of the form
$(\alpha,\infty)$ have bounded first coordinate, since
$\omega_1\times\{\infty\}$ is a closed copy of $\omega_1$.
In a prescribed pole neighbourhood choose a tail of the appropriate
parity, and take a successor $\alpha$ beyond both bounds. Since $L$
is closed and misses $(\alpha,\infty)$, all sufficiently large $n$
of that parity give isolated points $(\alpha,n)$ in the neighbourhood
outside $L$. The
[isolated point criterion](../../theorems/isolated-escape-compact-open-group.md)
now rules out continuous inversion. $\blacksquare$
