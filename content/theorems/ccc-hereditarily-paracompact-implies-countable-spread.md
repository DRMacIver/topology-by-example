---
name: 'Spaces with the countable chain condition and every subspace paracompact have countable spread'
kind: implication
hypotheses: [countable-chain-condition, hereditarily-paracompact]
conclusion: countable-spread
status: lean
lean: TopologyByExample.SatG.ccc_hereditarilyParacompact_countableSpread
---
## Statement

If a space satisfies the countable chain condition and each of its subspaces is paracompact, then every
discrete subspace is countable. Only the paracompactness of open subspaces is used, and no separation axiom
is assumed.

## Proof

*Locally finite open families are countable.* Let $(V_i)_{i \in I}$ be a locally finite family of nonempty
open sets in a space with the countable chain condition. Take a maximal pairwise disjoint family
$\mathcal{W}$ of nonempty open sets each meeting only finitely many $V_i$. It is countable. Its union is dense:
a nonempty open set $G$ missing it would contain, around any of its points, a smaller nonempty open set
meeting only finitely many $V_i$ and still missing the union, contradicting maximality. So each $V_i$ meets
some member of $\mathcal{W}$, and each member of $\mathcal{W}$ meets only finitely many $V_i$. Hence $I$ is
countable.

*The theorem.* Let $D$ be a discrete subspace, and choose for each $d \in D$ an open $O_d$ with
$O_d \cap D = \{d\}$. The set $Y = \bigcup_d O_d$ is open, so it satisfies the countable chain condition and is
paracompact. The cover $\{O_d \cap Y\}$ of $Y$ has a locally finite open refinement $\{V_d\}$ with
$V_d \subseteq O_d$ for each index $d$. Since $d \in Y$ lies in some $V_{d'} \subseteq O_{d'}$, and
$O_{d'} \cap D = \{d'\}$, we get $d' = d$; so $d \in V_d$ and $V_d$ is nonempty. By the first part, $D$ is
countable. $\blacksquare$
