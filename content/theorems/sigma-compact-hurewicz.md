---
name: Sigma compact spaces are Hurewicz
kind: implication
hypotheses: [sigma-compact]
conclusion: hurewicz
status: lean
lean: TopologyByExample.SelectionPrinciples.hurewicz_of_sigmaCompact
references:
- source: tsaban-2017-selection
  locator: §2, Hurewicz covering property
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md) space is [Hurewicz](selection-principles.md).

## Proof

Let $X$ be a $\sigma$-compact space, and write $X = \bigcup_{n \in \mathbb{N}} K_n$ with each $K_n$ compact. Replacing $K_n$ by $K_0 \cup \dots \cup K_n$, we may assume that $K_0 \subseteq K_1 \subseteq \dots$ is an increasing sequence of compact subsets covering $X$.

Let $(\mathcal{U}_n)_{n \in \mathbb{N}}$ be a sequence of open covers of $X$ such that no $\mathcal{U}_n$ has a finite subcover. For each $n \in \mathbb{N}$, compactness of $K_n$ gives a finite subfamily $\mathcal{F}_n \subseteq \mathcal{U}_n$ covering $K_n$. Set $V_n = \bigcup \mathcal{F}_n$ and $\mathcal{V} = \{V_n : n \in \mathbb{N}\}$. Each $V_n$ is open, and $V_n \ne X$ because $\mathcal{U}_n$ has no finite subcover. Moreover, every point $x \in X$ belongs to $K_m$ for some $m$, and hence $x \in V_n$ for all $n \ge m$.

In particular, $\mathcal{V}$ covers $X$ and is infinite: if $\mathcal{V}$ were finite, we could choose a point $x_V \in X \setminus V$ for each $V \in \mathcal{V}$, and then for sufficiently large $n$ the set $V_n \in \mathcal{V}$ would contain all of the finitely many points $x_V$, contradicting $x_{V_n} \notin V_n$. Finally, for any $x \in X$, choosing $m$ so that $x \in V_n$ for all $n \ge m$ ensures that every member of $\mathcal{V}$ omitting $x$ lies in $\{V_0, \dots, V_{m-1}\}$, a finite set. Therefore $\mathcal{V}$ is an open $\gamma$-cover of $X$. $\blacksquare$
