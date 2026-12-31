---
value: false
status: lean
lean: TopologyByExample.CorkscrewWithLine.not_cozeroComplemented
---
The second coordinate has cozero set
$U=\{p\}\times(\mathbb R\setminus\{0\})$.
Suppose the cozero set of a continuous $f:X\to\mathbb R$ is
disjoint from $U$. Then $f$ vanishes on $U$ and by continuity
also at $(p,0)$. The restriction $x\mapsto f(x,0)$ is
[constant on $C$](../separable-corkscrew-sequences/strongly-connected.md),
so $f$ vanishes everywhere. The only cozero set disjoint from $U$
is therefore empty.

Yet $U$ is not dense. The singleton $\{p\}$ is the
[closed set of sequences equal to $a$ from index $0$ onwards](../separable-corkscrew-sequences/baire.md).
Its inverse image under the first projection is the entire attached
line, a closed set missing $((b,a,a,\ldots),0)$. Thus $U$ has no
cozero complement. $\blacksquare$
