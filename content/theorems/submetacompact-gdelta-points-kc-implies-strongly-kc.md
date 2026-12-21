---
name: 'Submetacompact KC spaces with $G_\delta$ points are strongly KC'
kind: implication
hypotheses: [submetacompact, gdelta-points, kc-space]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.StronglyKCCriteria.stronglyKC_of_submetacompact_gdelta_kc
---
## Statement

Every [submetacompact](../properties/submetacompact.md) [KC](../properties/kc-space.md) space with [$G_\delta$ points](../properties/gdelta-points.md) is [strongly KC](../properties/strongly-kc.md).

## Proof

Let $A \subseteq X$ be countably compact, and suppose for contradiction that $A$ is not compact. By Zorn's lemma, extend an open cover of $A$ with no finite subcover to a maximal family $\mathcal{M}$ of open subsets of $X$ with no finite subfamily covering $A$.

If $\mathcal{M}$ covers $X$, choose a sequence $(\mathcal{V}_n)_{n \in \mathbb{N}}$ of open refinements of $\mathcal{M}$ covering $X$ such that every point of $X$ belongs to only finitely many members of $\mathcal{V}_n$ for some $n$. For each $n$, let $D_n$ be the set of points of $A$ at which $\mathcal{V}_n$ is point-countable. Countable compactness of $A$ supplies a finite subset $F_n \subseteq D_n$ whose stars in $\mathcal{V}_n$ cover $D_n$. Indeed, otherwise one could choose successive points of $D_n$ outside the stars of all previous choices. Each member of $\mathcal{V}_n$ would contain at most one term, contradicting the existence of a cluster point in $A$. The members of $\mathcal{V}_n$ meeting $F_n$ form a countable family. Taking the union over all $n$ gives a countable family of open sets refining $\mathcal{M}$ and covering $A$, hence a countable subcover of $A$ from $\mathcal{M}$, and therefore a finite subcover, contradicting the choice of $\mathcal{M}$.

Consequently some point $x \in X$ lies outside $\bigcup \mathcal{M}$, and in particular $x \notin A$. Writing $\{x\} = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n$ open, maximality yields finite subfamilies $\mathcal{F}_n \subseteq \mathcal{M}$ with $A \subseteq U_n \cup \bigcup \mathcal{F}_n$. Since every point of $A$ misses some $U_n$, $\bigcup_{n \in \mathbb{N}} \mathcal{F}_n$ is a countable cover of $A$ from $\mathcal{M}$, again giving a finite subcover by countable compactness.

Therefore $A$ is compact, and since $X$ is KC, $A$ is closed in $X$. $\blacksquare$
