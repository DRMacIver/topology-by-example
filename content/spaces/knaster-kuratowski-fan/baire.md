---
value: true
status: lean
lean: TopologyByExample.KnasterKuratowskiFan.baireSpace
---
The set $K^* = K \setminus \{p\}$ is open in $K$, since points are closed in the metrizable space
$K$. It is dense in $K$: by the computation in the proof that [$K$ is connected](connected.md), the
points $\ell(e, y)$ for a fixed $e \in E$ and rational $y < \tfrac12$ lie in $K^*$ and tend to $p$
as $y \to \tfrac12$ (and $E$ is nonempty, [since it is dense in $C$](results/endpoints.md)). In
the subspace topology $K^*$ is the
[punctured Knaster–Kuratowski fan](../punctured-knaster-kuratowski-fan/index.md), which
[is a Baire space](../punctured-knaster-kuratowski-fan/baire.md). So $K$ is a Baire space, since
[a space with a dense open Baire subspace is a Baire space](../../theorems/baire-dense-open-subspace.md).
$\blacksquare$
