---
value: false
status: lean
lean: TopologyByExample.BabelCube.not_extremallyDisconnected
---
Let $P = \{a_0, a_1, b_0, b_1\}$ be the factor homeomorphic to the
[pseudocircle](../pseudocircle/index.md). It is not extremally disconnected: the closure of the
open point $b_0$ is $\{a_0, a_1, b_0\}$, which is not open, since every open set containing $a_0$
contains $b_1$.

Splitting off this factor, $\mathcal{B}$ is homeomorphic to $P \times Y$ with
$Y = \prod_{X \neq P} X$, which is nonempty. If $\mathcal{B}$ were extremally disconnected, so
would $P$ be, since
[the first factor of an extremally disconnected product with a nonempty second factor is extremally disconnected](../../theorems/product-extremally-disconnected-first-factor.md).
So $\mathcal{B}$ is not extremally disconnected. $\blacksquare$
