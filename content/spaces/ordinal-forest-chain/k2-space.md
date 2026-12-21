---
value: true
status: lean
lean: TopologyByExample.ForestChain.k2
---
## Proof

Let $U$ have open inverse image under every continuous map from a compact
Hausdorff space. The [ordinal intervals](index.md) are compact Hausdorff,
as is the domain $[0,\omega]$ of each root sequence with its limit.
These maps ensure the first two openness conditions on $K$. Whenever
every neighbourhood of $q\in U$ contains $p$, the constant sequence at
$p$ converges to $q$. The corresponding test on $[0,\omega]$ forces
$p\in U$. This gives the finite intersection condition and forces
$T\subseteq U$ whenever $U$ meets $K$.

The trace on $T$ is open since otherwise a sequence in its complement
would converge to one of its points, by first countability. This too
would contradict the test on $[0,\omega]$. Thus $U$ is open. $\blacksquare$
