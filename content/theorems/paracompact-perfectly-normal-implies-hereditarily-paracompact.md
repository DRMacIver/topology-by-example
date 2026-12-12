---
name: Paracompactness is hereditary in perfectly normal spaces
kind: implication
hypotheses: [paracompact, perfectly-normal]
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.hereditarilyParacompact_of_paracompact_perfectlyNormal
---
## Statement

Every [paracompact](../properties/paracompact.md)
[perfectly normal](../properties/perfectly-normal.md) space is
[hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Let $S \subseteq X$ and write an open cover of $S$ as $S \cap V_i$ with
$V_i$ open in $X$. By perfect normality write $\bigcup_i V_i=\bigcup_n F_n$
with $F_n$ closed in $X$.

For each $n$ there is a locally finite family of open sets $W_{n,i} \subseteq V_i$
covering $F_n$. Indeed, refine the cover of $X$ by the $V_i$ and
$X \setminus F_n$, assign each member of a locally finite open refinement
to one covering set, and take the union of the members assigned to each $V_i$.
By normality choose an open $A_n$ with
$$
F_n \subseteq A_n \subseteq \overline{A_n} \subseteq \bigcup_i W_{n,i}.
$$

Take the open sets in $S$ given by
$$
S \cap \left(W_{n,i} \setminus \bigcup_{k<n}\overline{A_k}\right).
$$
They cover $S$, since each point survives at the first stage $n$ at which
it belongs to some $W_{n,i}$. At a point in $S \cap F_n$, the neighbourhood
$S \cap A_n$ misses every later stage. Local finiteness at the finitely many
stages up to $n$ gives local finiteness of the refinement. $\blacksquare$
