---
name: "T₀ C-spaces with a base of compact open sets are B-spaces"
kind: implication
hypotheses: [t0, c-space, compact-open-basis]
conclusion: b-space
status: lean
lean: TopologyByExample.bSpace_of_cSpace_of_prespectral
---
## Statement

Every [T₀](../properties/t0.md) [C-space](../properties/c-space.md) with a [base of compact open sets](../properties/compact-open-basis.md) is a [B-space](../properties/b-space.md).

## Proof

Let $U$ be open and $x \in U$. Choose a compact open set $K$ with $x \in K \subseteq U$. By the C-space property, $K$ is covered by the open sets $\operatorname{int}(\uparrow y)$ for $y \in K$, so compactness gives a finite subset $F \subseteq K$ with $K = \bigcup_{y \in F} \operatorname{int}(\uparrow y)$. Pick a minimal element $y_0$ of $\{y \in F : y \le x\}$ in the specialisation partial order. Applying the C-space property to $y_0 \in K$ yields $w \in K$ with $y_0 \in \operatorname{int}(\uparrow w)$; then $w \ge y_1$ for some $y_1 \in F$, so $y_1 \le w \le y_0 \le x$ forces $y_1 = y_0$ by minimality and $w = y_0$ by antisymmetry. Hence $y_0 \in \operatorname{int}(\uparrow y_0)$, which implies $\uparrow y_0 = \operatorname{int}(\uparrow y_0)$ is open with $x \in \uparrow y_0 \subseteq U$. $\blacksquare$
