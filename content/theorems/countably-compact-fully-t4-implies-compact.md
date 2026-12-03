---
name: Countably compact and fully T₄ implies compact
kind: implication
hypotheses: [countably-compact, fully-t4]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_countablyCompactSpace_of_fullyT4Space
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[fully T₄](../properties/fully-t4.md) space is [compact](../properties/compact.md).

## Proof

Let $X$ be a countably compact, fully T₄ space, and suppose for a contradiction that an open cover $\mathcal{U}$ of $X$ has no finite subcover. By the [point-star characterisation of full T₄](../properties/fully-t4.md), there is an open cover $\mathcal{V}$ of $X$ such that for every $x \in X$ the star $\operatorname{st}(x, \mathcal{V}) = \bigcup\{V \in \mathcal{V} : x \in V\}$ lies in some member $U(x) \in \mathcal{U}$.

Define a sequence $(x_n)_{n \in \mathbb{N}}$ recursively by choosing $x_n \in X \setminus \bigcup_{m < n} U(x_m)$; this is always possible because $\{U(x_m) : m < n\}$ is a finite subfamily of $\mathcal{U}$ and therefore does not cover $X$. No set $V \in \mathcal{V}$ can contain two terms $x_m, x_n$ with $m < n$: if $x_m \in V$, then $V \subseteq \operatorname{st}(x_m, \mathcal{V}) \subseteq U(x_m)$, whereas $x_n \notin U(x_m)$.

By [countable compactness](../properties/countably-compact.md), the sequence $(x_n)_{n \in \mathbb{N}}$ has a cluster point $p \in X$ (every neighbourhood of $p$ contains $x_n$ for infinitely many $n$). Choose $V \in \mathcal{V}$ with $p \in V$. Then $V$ is an open neighbourhood of $p$ containing $x_n$ for infinitely many $n$, contradicting that $V$ contains at most one term of the sequence. $\blacksquare$
