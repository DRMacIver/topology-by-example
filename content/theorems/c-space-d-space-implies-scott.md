---
name: '$C$-spaces that are $d$-spaces have the Scott topology'
kind: implication
hypotheses: [c-space, d-space]
conclusion: scott
status: lean
lean: TopologyByExample.scottTopologySpace_of_cSpace_of_dSpace
---
## Statement

Every [$C$-space](../properties/c-space.md) that is a [$d$-space](../properties/d-space.md) [has the Scott topology](../properties/scott.md).

## Proof

Let $X$ be a $C$-space and a $d$-space. Every open set $U$ is saturated and meets every nonempty directed set whose least upper bound $s$ lies in $U$, because $s \in \overline{D}$ in a $d$-space. Conversely, let $U \subseteq X$ be Scott-open and $x \in U$. Set $D_x = \{y \in X : x \in \operatorname{int}(\uparrow y)\}$. Applying the $C$-space property to $X$ and to $\operatorname{int}(\uparrow y_1) \cap \operatorname{int}(\uparrow y_2)$ shows that $D_x$ is nonempty and directed; its least upper bound is $x$, because if $x \not\le_\tau u$ then applying the $C$-space property to $X \setminus \overline{\{u\}}$ produces $y \in D_x$ with $y \not\le_\tau u$. Since $U$ is Scott-open and $x \in U$, some $y \in D_x \cap U$, giving $x \in \operatorname{int}(\uparrow y) \subseteq \uparrow y \subseteq U$. Hence $U$ is open. $\blacksquare$
