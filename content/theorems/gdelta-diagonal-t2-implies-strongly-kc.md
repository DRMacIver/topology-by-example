---
name: 'Hausdorff spaces with a $G_\delta$-diagonal are strongly KC'
kind: implication
hypotheses: [gdelta-diagonal, t2]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.SatG.stronglyKC_of_gdelta_diagonal
---
## Statement

Every Hausdorff space with a $G_\delta$-diagonal is strongly KC: each countably compact subset is closed.

## Proof

Let $C \subseteq X$ be countably compact. The diagonal of the subspace $C$ is the preimage of the diagonal
of $X$ under the continuous map $C \times C \to X \times X$, so it is a $G_\delta$-set in $C \times C$. A
countably compact space with a $G_\delta$-diagonal is compact, so $C$ is compact, and a compact subset of a
Hausdorff space is closed. $\blacksquare$
