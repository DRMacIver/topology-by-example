---
value: false
status: lean
lean: TopologyByExample.LabelledCylinders.not_cozeroComplementedSpace
---
Choose distinct letters $a_j$ and put $U=\bigcup_j\widehat{D_{a_j}}$.
This is a [cozero set](../../glossary/zero-and-cozero-sets.md).
The summands in
$$
\sum_{j=0}^\infty 2^{-j-1}\mathbf 1_{\widehat{D_{a_j}}}
$$
are continuous since the enlarged cylinders are
[clopen](zero-dimensional.md), and the series converges uniformly to
a function positive exactly on $U$.

If a disjoint cozero set is given by $V=\{x:f(x)\ne 0\}$ with
$f:X\to\mathbb R$ continuous, then $f$ vanishes on every $D_{a_j}$.
It [vanishes on all but countably many first-letter cylinders](results/support.md).
Choose $a$ outside these exceptions and the $a_j$. The nonempty open
set $\widehat{D_a}$ misses $U\cup V$, since any intersection would
be open and [contain a word](results/dense-product.md). $\blacksquare$
