---
name: 'Noetherian T₀ $C$-spaces are $B$-spaces'
kind: implication
hypotheses: [t0, noetherian, c-space]
conclusion: b-space
status: lean
lean: TopologyByExample.bSpace_of_noetherian_of_cSpace
---
## Statement

Every [T₀](../properties/t0.md) [Noetherian](../properties/noetherian.md) [$C$-space](../properties/c-space.md) is a [$B$-space](../properties/b-space.md).

## Proof

Let $X$ be T₀, Noetherian, and a $C$-space, and let $U \subseteq X$ be open with $x \in U$. Because $X$ is a $C$-space, $U = \bigcup_{y \in U} \operatorname{int}(\uparrow y)$. Because $X$ is Noetherian, $U$ is compact, so there is a finite subset $F \subseteq U$ with $U = \bigcup_{y \in F} \operatorname{int}(\uparrow y)$. Let $M \subseteq F$ be the set of $\le_\tau$-minimal elements of $F$. For each $m \in M$, since $m \in U$, there is $y \in F$ with $m \in \operatorname{int}(\uparrow y) \subseteq \uparrow y$, so $y \le_\tau m$ and therefore $y = m$ by minimality. Thus $m \in \operatorname{int}(\uparrow m)$, and since $\operatorname{int}(\uparrow m)$ is open and upward-closed, $\uparrow m = \operatorname{int}(\uparrow m)$ is open. Picking $y \in F$ with $x \in \operatorname{int}(\uparrow y)$ and $m \in M$ with $m \le_\tau y$ yields $m \in U$ with $\uparrow m$ open and $x \in \uparrow m$. $\blacksquare$
