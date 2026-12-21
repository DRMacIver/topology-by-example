---
value: true
status: lean
lean: TopologyByExample.ScottPowerChain.quasiSober
---
Let $C$ be a nonempty irreducible closed subset of $X$.
The Sierpiński space is sober, since its nonempty closed sets are
the closed singleton and the whole space, each the closure of a unique
point. Thus $K$ is sober by the [product theorem](../../theorems/sober-products.md).
If $C\subseteq K$, it is irreducible and closed in $K$, so it has a
generic point there. The closure of that point in $X$ is still $C$
because $K$ is closed.

Otherwise $C$ contains a point of $T$ and therefore all of $K$.
Its trace on $T$ is either $\{0,\ldots,n\}$ for some $n$ or the
whole chain. In the first case $C$ is the closure of $\{n\}$ in $X$,
and in the second it is the closure of $\{\top\}$. $\blacksquare$
