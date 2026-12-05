---
name: Completely regular, pseudocompact, countably paracompact spaces are countably compact
kind: implication
hypotheses: [completely-regular, pseudocompact, countably-paracompact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.countablyCompactSpace_of_pseudocompact_of_countablyParacompact
---
## Statement

Every [completely regular](../properties/completely-regular.md),
[pseudocompact](../properties/pseudocompact.md),
[countably paracompact](../properties/countably-paracompact.md) space is
[countably compact](../properties/countably-compact.md).

## Proof

Let $\mathcal{U}$ be a countable open cover of $X$. Because $X$ is countably
paracompact, $\mathcal{U}$ has a locally finite open refinement $\mathcal{V}$.
By the
[theorem on locally finite open families in pseudocompact spaces](pseudocompact-locally-finite-open.md),
only finitely many members $V_1, \dots, V_m$ of $\mathcal{V}$ are nonempty. For
each $k \in \{1, \dots, m\}$, choose $U_k \in \mathcal{U}$ with
$V_k \subseteq U_k$. Then $\{U_1, \dots, U_m\}$ is a finite subcover of
$\mathcal{U}$, so $X$ is countably compact. $\blacksquare$
