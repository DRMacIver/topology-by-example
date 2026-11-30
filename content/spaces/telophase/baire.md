---
value: true
status: lean
lean: TopologyByExample.Telophase.baireSpace
---
Let $U = X \setminus \{1^*\}$. By the result that
[removing an endpoint leaves a copy of $I$](results/removing-an-endpoint.md), $U$ is open and
homeomorphic to $I$, a compact metric space, which is a Baire space since
[completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md).
It is dense, since every neighbourhood $\{1^*\} \cup (a, 1)$ of $1^*$ meets it. So $X$ is a Baire
space, since
[a space with a dense open Baire subspace is a Baire space](../../theorems/baire-dense-open-subspace.md).
$\blacksquare$
