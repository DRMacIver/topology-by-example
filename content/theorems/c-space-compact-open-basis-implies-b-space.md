---
name: "C-spaces with a base of compact open sets are B-spaces"
kind: implication
hypotheses: [c-space, compact-open-basis]
conclusion: b-space
status: lean
lean: TopologyByExample.bSpace_of_cSpace_of_prespectral_noT0
---
## Statement

Every [C-space](../properties/c-space.md) with a [base of compact open sets](../properties/compact-open-basis.md) is a [B-space](../properties/b-space.md).

## Proof

Let $U$ be open and $x \in U$. Choose a compact open set $K$ with $x \in K \subseteq U$. By the C-space property, $K$ is covered by the open sets $\operatorname{int}(\uparrow y)$ for $y \in K$, so compactness gives a finite subset $F \subseteq K$ with $K = \bigcup_{y \in F} \operatorname{int}(\uparrow y)$. Pick $y_0$ in the nonempty finite set $\{y \in F : y \le x\}$ minimal up to equivalence in the specialisation preorder (so $y \le y_0$ implies $y_0 \le y$ for every $y \in F$ with $y \le x$). Applying the C-space property to $y_0 \in K$ yields $w \in K$ with $y_0 \in \operatorname{int}(\uparrow w)$; then $y_1 \le w$ for some $y_1 \in F$, so $y_1 \le w \le y_0 \le x$ forces $y_0 \le y_1 \le w$ by minimality. Because $w \le y_0$ and $y_0 \le w$, the saturations $\uparrow w$ and $\uparrow y_0$ coincide. Hence $y_0 \in \operatorname{int}(\uparrow y_0)$, which implies $\uparrow y_0 = \operatorname{int}(\uparrow y_0)$ is open with $x \in \uparrow y_0 \subseteq U$. $\blacksquare$
