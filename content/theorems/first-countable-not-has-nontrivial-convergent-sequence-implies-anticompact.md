---
name: Every first-countable space with no nontrivial convergent sequence is anticompact
kind: implication
hypotheses: [first-countable, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
status: lean
lean: TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_anticompact
---
## Statement

Every [first-countable](../properties/first-countable.md) topological space that does not [have a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) is [anticompact](../properties/anticompact.md).

## Proof

Let $x \in X$ have a decreasing countable neighbourhood basis $U_0 \supseteq U_1 \supseteq \cdots$. If every $U_n$ were infinite, one could recursively pick pairwise distinct points $x_n \in U_n$, yielding an injective sequence converging to $x$, contrary to hypothesis. Hence every point of $X$ has a finite open neighbourhood. Any compact subset $K \subseteq X$ is covered by finitely many of these finite open neighbourhoods, so $K$ is finite. $\blacksquare$
