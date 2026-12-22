---
value: false
status: lean
lean: TopologyByExample.LiphamGlued.DoubleArrowPlanar.not_hasDispersionPoint
---
## Proof

No point disconnects $X$. For $f \in F$, the set $X \setminus \{f\}$ is the
union of the connected sets $\sigma_g(M)$ with $g \ne f$, which all contain $M \setminus \{p\}$. For
$x \in M \setminus \{p\}$, the set $X \setminus \{x\}$ is the union of the sets
$\sigma_g(M \setminus \{x\})$, $g \in F$. These are connected, because
[every puncture of $M$ is connected](../cantor-tree-biconnected-set/has-dispersion-point.md), and they all contain
the nonempty set $M \setminus \{p, x\}$. In both cases the union is connected, with more than one point, so
it is not totally disconnected. $\blacksquare$
