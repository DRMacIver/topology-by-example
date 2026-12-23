---
value: false
status: lean
lean: TopologyByExample.FlatCantor.not_sigmaLocallyFiniteBase
---
Let $X$ be the space and $Z=r^{-1}(0)$. Since $0$ is the least element of $P$, the points of $Z$ have the same neighbourhoods in $X$ as in $C$. So $Z$ carries the topology of a subspace of the compact metrizable space $C$. It is second countable, and hence Lindelöf.

Every open set $W\supseteq Z$ of $X$ is dense in $X$. Indeed, let $x\in X$ and let $U$ be an open neighbourhood of $x$ in $C$. As $Z$ is dense in $C$, there is a point $z\in Z\cap U$, and $W$ contains an open neighbourhood $V$ of $z$ in $C$. The fibre of $r$ through $x$ is dense in $C$, so it has a point in $U\cap V$. This point lies in $W$ and in the basic neighbourhood $\{y\in U:r(y)\ge r(x)\}$ of $x$.

If $X$ had a σ-locally finite base, [it would be second countable](../../theorems/lindelof-subspace-dense-neighbourhoods-second-countable.md) and hence Lindelöf. But it is [not Lindelöf](lindelof.md). $\blacksquare$
