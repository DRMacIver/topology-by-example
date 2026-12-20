---
value: true
status: lean
lean: TopologyByExample.PinchedStrip.pseudoradial
---
The [well-based](../closed-long-ray/well-based.md) compact Hausdorff
ray $L$ is [radial](../../theorems/well-based-implies-radial.md) and hence
[sequentially compact](../../theorems/radial-compact-t2-implies-sequentially-compact.md).

Let $A$ be [radially closed](../../properties/pseudoradial.md) in
$L\times I$ and let $(x,t)\in\overline A$. Take a closed neighbourhood
$F$ of $x$ in $L$. The projection of $A\cap(F\times I)$ onto $I$ has
$t$ in its closure, so there are $(x_n,t_n)\in A\cap(F\times I)$ with
$t_n\to t$. Pass to a subsequence on which $x_n$ converges to some
$y\in F$. Then $(y,t)\in A$. Thus every closed neighbourhood of $x$
meets $\{z:(z,t)\in A\}$. This set is radially closed and hence closed
in $L$. Since $L$ is regular, it contains $x$, proving $(x,t)\in A$.

Continuous inverse images preserve radial closedness. Thus a radially
closed set in $K$ is closed by pulling back along the quotient $q$.
A radially closed set in $X$ therefore has closed trace on $K$ and
also on $I^+$ by first countability. If it contains $t^+$ it contains
$e(t)$ by the constant sequence at $t^+$. These are the conditions for
closedness in $X$. $\blacksquare$
