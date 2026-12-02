---
value: false
status: lean
lean: TopologyByExample.LongLexicographicProduct.not_firstCountableTopology
---
The map $y\mapsto((0,m),y)$ embeds $L^*$ as a subspace of $L\times L^*$, and
[subspaces of first countable spaces are first countable](../../theorems/subspace-first-countable.md).
So it suffices to show that $L^*$ is not first countable.

Suppose that it is. Since $L$ has no greatest element, every neighbourhood of $\infty$ meets
$L$, so $\infty$ lies in the closure of $L$. By first countability there is a sequence
$(x_n)$ of points of $L$ converging to $\infty$. The ordinal coordinates of the $x_n$ are
countably many countable ordinals, so they have an upper bound $\gamma<\omega_1$, and every $x_n$
lies below $b=(\gamma+1,m)$. Then $\{s : s>b\}$ is a neighbourhood of $\infty$ containing no
$x_n$, a contradiction. $\blacksquare$
