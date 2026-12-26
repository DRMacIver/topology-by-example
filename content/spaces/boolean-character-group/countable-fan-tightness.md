---
value: true
status: lean
lean: TopologyByExample.BooleanCharacterGroup.fanTightness
---
The [characters are continuous](results/characters.md), and $G$
has the topology of pointwise convergence. Thus $G$ is a subspace
of the [pointwise function space](../../operators/pointwise-function-space.md)
$C_p(K,D)$.

The finite discrete group $D$ is
[compact](../../theorems/finite-implies-compact.md) and
[metrizable](../../theorems/discrete-implies-metrizable.md).
Its countable power $K$ is
[compact](../../theorems/countable-power-compact.md), hence
[$\sigma$-compact](../../theorems/compact-implies-sigma-compact.md)
and [$\omega$-Menger](../../theorems/sigma-compact-implies-omega-menger.md).
It follows that $C_p(K,D)$ has
[countable fan tightness](../../theorems/pointwise-function-space-countable-fan-tightness.md).
This property [passes to subspaces](../../theorems/fan-tightness-hereditary.md),
so it holds in $G$. $\blacksquare$

In particular, $G$ is
[countably tight](../../theorems/countable-fan-tightness-implies-countable-tightness.md).
