---
name: '$C$-spaces that are $d$-spaces are sober'
kind: implication
hypotheses: [c-space, d-space]
conclusion: sober
status: lean
lean: TopologyByExample.soberSpace_of_cSpace_of_dSpace
---
## Statement

Every [$C$-space](../properties/c-space.md) that is a [$d$-space](../properties/d-space.md) is [sober](../properties/sober.md).

## Proof

Let $X$ be a $C$-space and a $d$-space, and let $F \subseteq X$ be a nonempty irreducible closed subset. Put $D_F = \{y \in X : \operatorname{int}(\uparrow y) \cap F \ne \emptyset\}$. Because $F$ is nonempty and $X$ is a $C$-space, $D_F$ is nonempty. Given $y_1, y_2 \in D_F$, irreducibility of $F$ gives $p \in \operatorname{int}(\uparrow y_1) \cap \operatorname{int}(\uparrow y_2) \cap F$, and the $C$-space property gives $z \in \operatorname{int}(\uparrow y_1) \cap \operatorname{int}(\uparrow y_2)$ with $p \in \operatorname{int}(\uparrow z)$, so $z \in D_F$ with $y_1, y_2 \le_\tau z$. Thus $D_F$ is directed. Since $X$ is a $d$-space, $D_F$ has a least upper bound $s \in \overline{D_F}$. For each $y \in D_F$, any $p \in \operatorname{int}(\uparrow y) \cap F$ satisfies $y \le_\tau p$, so $y \in \overline{\{p\}} \subseteq F$; hence $D_F \subseteq F$ and $s \in F$. For any $p \in F$ and open $U \ni p$, choosing $y \in U$ with $p \in \operatorname{int}(\uparrow y)$ gives $y \in D_F$, hence $y \le_\tau s$ and $s \in U$. Thus $F = \overline{\{s\}}$. $\blacksquare$
