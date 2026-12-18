---
name: 'Disjoint refinements from clopen separators'
kind: implication
hypotheses: [paracompact, ultranormal]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.ultraparacompact_of_ultranormal
cross_ids:
  pi-base: [T000767]
---
## Statement

Every paracompact ultranormal space is ultraparacompact.

## Proof

Take a locally finite open refinement $(V_i)$ of the given cover.
Ultranormality implies normality, so the shrinking lemma gives a closed
cover $(C_i)$ with $C_i\subseteq V_i$. Choose clopen sets $W_i$ between
$C_i$ and $V_i$ by separating $C_i$ from the complement of $V_i$.

Group points according to the sets $W_i$ containing them. Each class
is open. It is the intersection of the finitely many $W_i$ containing
a representative, minus the union of the rest, which is closed by
local finiteness. These classes form the required disjoint refinement.
$\blacksquare$
