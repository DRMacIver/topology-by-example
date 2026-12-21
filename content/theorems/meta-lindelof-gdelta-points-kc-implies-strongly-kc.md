---
name: 'Meta-Lindelöf KC spaces with $G_\delta$ points are strongly KC'
kind: implication
hypotheses: [meta-lindelof, gdelta-points, kc-space]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.StronglyKCCriteria.stronglyKC_of_metaLindelof_gdelta_kc
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md) [KC](../properties/kc-space.md) space with [$G_\delta$ points](../properties/gdelta-points.md) is [strongly KC](../properties/strongly-kc.md).

## Proof

Let $A \subseteq X$ be countably compact, and suppose for contradiction that $A$ is not compact. Extend an open cover of $A$ with no finite subcover of $A$ by Zorn's lemma to a maximal family $\mathcal{M}$ of open sets of $X$ such that no finite subfamily of $\mathcal{M}$ covers $A$.

If $\mathcal{M}$ covers $X$, let $\mathcal{V}$ be a point-countable open refinement of $\mathcal{M}$ covering $X$. Since $A$ is countably compact, finitely many points of $A$ have stars in $\mathcal{V}$ covering $A$; otherwise an inductive sequence avoiding all previous stars would have no cluster point in $A$. Because $\mathcal{V}$ is point-countable, the members of $\mathcal{V}$ meeting this finite set form a countable cover of $A$. Replacing each by a containing member of $\mathcal{M}$ yields a countable cover of $A$ from $\mathcal{M}$, and countable compactness of $A$ gives a finite subcover, contradicting the choice of $\mathcal{M}$.

Hence some point $x \in X$ lies outside $\bigcup \mathcal{M}$. Since $A \subseteq \bigcup \mathcal{M}$, we have $x \notin A$. Write $\{x\} = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n$ open. As $x \in U_n$ and $x \notin \bigcup \mathcal{M}$, no $U_n$ belongs to $\mathcal{M}$, so maximality supplies a finite $\mathcal{F}_n \subseteq \mathcal{M}$ with $A \subseteq U_n \cup \bigcup \mathcal{F}_n$. Every point of $A$ differs from $x$ and therefore misses some $U_n$, so $\bigcup_{n \in \mathbb{N}} \mathcal{F}_n$ is a countable cover of $A$ by members of $\mathcal{M}$. Countable compactness of $A$ again produces a finite subcover, a contradiction.

Thus $A$ is compact, and since $X$ is KC, $A$ is closed in $X$. $\blacksquare$
