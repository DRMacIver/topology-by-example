---
name: 'Ultranormal spaces have covering dimension at most one'
kind: implication
hypotheses: [ultranormal]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.dimAtMostOne_of_ultranormal
---
## Statement

Ultranormal spaces have covering dimension at most one.

## Proof

In fact every finite open cover admits a pairwise disjoint open refinement.
The space is [normal](ultranormal-implies-normal.md), so shrink a finite
open cover $(U_i)$ to a closed cover $(F_i)$ with $F_i\subseteq U_i$.
By ultranormality, $F_i$ and $X\setminus U_i$ have a clopen separator
$C_i$ with $F_i\subseteq C_i\subseteq U_i$. Order the finitely many
indices and delete all earlier $C_j$ from each $C_i$. The resulting
clopen sets still cover and are pairwise disjoint. $\blacksquare$
