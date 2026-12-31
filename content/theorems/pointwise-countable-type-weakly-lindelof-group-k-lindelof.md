---
name: 'Weakly Lindelöf groups of pointwise countable type are $k$-Lindelöf'
kind: implication
hypotheses: [admits-topological-group-structure, weakly-lindelof, pointwise-countable-type]
conclusion: k-lindelof
status: lean
lean: TopologyByExample.Alpha.CompactGroup.cover_of_admits
lean_proof: "@TopologyByExample.Alpha.CompactGroup.cover_of_admits X t h1 h2 h3"
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
is [$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

*A countable family of translates.* Take a
[compact subgroup](group-compact-subgroup-countable-character.md) $K$ with
countable neighbourhood base $(U_n)$. For each $n$ choose a symmetric
open identity neighbourhood $V_n$ with $V_nV_n\subseteq U_n$. Cover $G$
by [countably many left translates](group-countable-translates.md) of
$V_n$. Let $\mathcal L$ collect these translates for all $n$.

*Thinning a $k$-cover.* Given an open $k$-cover $\mathcal U$, choose
one member containing $\bigcup F$ for each finite $F\subseteq\mathcal L$
for which such a member exists. This makes only countably many choices.

Let $S$ be compact. Then $SK$ is compact, so some $O\in\mathcal U$
contains $SK$. The inverse image of $O$ under multiplication contains
$S\times K$. By the tube lemma it contains $S\times U_n$ for some $n$.
Each chosen translate of $V_n$ meeting $S$ at $x$ lies in
$xV_n^{-1}V_n\subseteq xU_n\subseteq O$. Finitely many of these translates
cover $S$, so the member chosen for that finite family contains $S$. $\blacksquare$
