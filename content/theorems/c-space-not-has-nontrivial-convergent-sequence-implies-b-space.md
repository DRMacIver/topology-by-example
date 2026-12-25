---
name: C-spaces without nontrivial convergent sequences are B-spaces
kind: implication
hypotheses: [c-space, ~has-nontrivial-convergent-sequence]
conclusion: b-space
status: lean
lean: TopologyByExample.bSpace_of_cSpace_of_not_hasNontrivialConvergentSequence
---
## Statement

Every [C-space](../properties/c-space.md) that [has no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) is a [B-space](../properties/b-space.md).

## Proof

Suppose for contradiction that some open set $U$ and point $x \in U$ admit no $y \in U$ whose principal upper set $\uparrow y$ is open and contains $x$. Then whenever $z \in U$ satisfies $x \in \operatorname{int}(\uparrow z)$, we must have $z \notin \operatorname{int}(\uparrow z)$; otherwise $\operatorname{int}(\uparrow z)$ would be an open set containing $z$, forcing $\uparrow z = \operatorname{int}(\uparrow z)$ to be open.

Using the C-space property repeatedly, choose $y_0 \in U$ with $x \in \operatorname{int}(\uparrow y_0)$, and for each $n$ choose $y_{n+1} \in \operatorname{int}(\uparrow y_n)$ with $x \in \operatorname{int}(\uparrow y_{n+1})$. Because every open set is upward-closed under the specialisation preorder, $y \in \operatorname{int}(\uparrow z)$ implies $\uparrow y \subseteq \uparrow z$ and hence $\operatorname{int}(\uparrow y) \subseteq \operatorname{int}(\uparrow z)$. By induction on $n$, for all $m < n$ we have $y_n \in \operatorname{int}(\uparrow y_m)$ while $y_m \notin \operatorname{int}(\uparrow y_m)$, so the sequence $(y_n)$ is injective. Every open neighbourhood of $y_0$ contains $\uparrow y_0$ and hence contains every term $y_n$, so $y_n \to y_0$, giving a nontrivial convergent sequence. $\blacksquare$
