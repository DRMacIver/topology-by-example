---
name: T₁ P-spaces are anticompact
kind: implication
hypotheses: [p-space, t1]
conclusion: anticompact
axioms: []
status: lean
lean: TopologyByExample.anticompactSpace_of_pSpace_of_t1Space
---
## Statement

Every $T_1$ [P-space](../properties/p-space.md) is
[anticompact](../properties/anticompact.md): every compact subset is finite.

## Proof

Let $X$ be a $T_1$ P-space and suppose for contradiction that $K \subseteq X$ is an
infinite compact subset. Choose a countably infinite subset $A \subseteq K$.

In a $T_1$ P-space, every countable subset $S \subseteq X$ is closed, because its
complement $X \setminus S = \bigcap_{x \in S} (X \setminus \{x\})$ is a countable
intersection of open sets and therefore open. In particular, $A$ is closed in $X$ and
hence compact as a closed subset of $K$. For each $a \in A$, the set
$A \setminus \{a\}$ is countable and therefore closed, so
$U_a = X \setminus (A \setminus \{a\})$ is an open neighbourhood of $a$ meeting $A$
only at $a$. The family $\{U_a : a \in A\}$ is an open cover of $A$ with no finite
subcover, contradicting the compactness of $A$. $\blacksquare$
