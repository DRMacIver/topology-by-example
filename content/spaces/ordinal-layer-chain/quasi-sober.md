---
value: true
status: lean
lean: TopologyByExample.OrdinalLayerChain.sober
---
## Proof

Let $C$ be a nonempty irreducible closed subset of $X$. If it lies
in $K$, it remains irreducible in the ordinal layers. Its closure
there has a generic point by [quasi-sobriety](../ordinal-layers/quasi-sober.md).
As $K$ is open and meets this closure, it contains the generic point.
The closure of the point in $K$ is $C$, and its closure in $X$ is the
same since $K$ is closed in $X$.

If $C$ meets $T$, it contains $K$ since every neighbourhood of each
point of $K$ contains $T$. The trace of $C$ on $T$ is either an
initial segment ending at a natural number $n$, or all of $T$.
In the first case $C$ is the closure of $n$ and in the second it is
the closure of $\top$. $\blacksquare$
