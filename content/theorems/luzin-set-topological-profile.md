---
name: A Luzin set yields a crowded Rothberger second-category non-Hurewicz subspace of Baire space
kind: general
status: lean
axioms: [exists-luzin-set]
lean: TopologyByExample.CohenAndRandomTopology.existsLuzinSet_exists_crowded_rothberger_secondCategory_not_hurewicz
concerns:
  properties: [has-isolated-point, rothberger, second-category, cardinality-aleph-one]
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 5 (Miller), §2, pp. 205–208
- source: just-miller-scheepers-szeptycki-1995
  locator: §2
---
## Statement

A space $X$ is *Hurewicz* if for every sequence $(\mathcal{U}_n)_{n \in \mathbb{N}}$ of open covers of $X$ with no finite subcover, there exist finite subfamilies $\mathcal{F}_n \subseteq \mathcal{U}_n$ such that every $x \in X$ belongs to $\bigcup \mathcal{F}_n$ for all but finitely many $n \in \mathbb{N}$.

Assume the [existence of a Luzin set](../axioms/exists-luzin-set.md). There exists a subspace $S \subseteq \mathbb{N}^{\mathbb{N}}$ of cardinality $\aleph_1$ with [no isolated points](../properties/has-isolated-point.md) that is [Rothberger](../properties/rothberger.md) and [of second category](../properties/second-category.md) in itself, yet not Hurewicz.

## Proof

Let $L_0 \subseteq \mathbb{N}^{\mathbb{N}}$ be a Luzin set, and pick a subset $L_1 \subseteq L_0$ of cardinality $\aleph_1$. Let $\mathcal{B}$ be a countable base for $\mathbb{N}^{\mathbb{N}}$, set $W = \bigcup \{U \in \mathcal{B} : L_1 \cap U \text{ is countable}\}$, and put $S = L_1 \setminus W$. Because $L_1 \cap W$ is countable, $S$ is uncountable of cardinality $\aleph_1$, remains a Luzin set in $\mathbb{N}^{\mathbb{N}}$, and has no isolated points (an isolated point $x \in S$ would yield $U \in \mathcal{B}$ with $x \in U$ and $S \cap U = \{x\}$, making $L_1 \cap U$ countable and hence $x \in W$).

*Rothberger.* Let $(\mathcal{U}_n)_{n \in \mathbb{N}}$ be a sequence of open covers of $S$. Since $S$ is separable and nonempty, fix a dense sequence $(d_k)_{k \in \mathbb{N}}$ in $S$. For each $k \in \mathbb{N}$, pick $U_{2k} \in \mathcal{U}_{2k}$ with $d_k \in U_{2k}$. The union $V = \bigcup_{k \in \mathbb{N}} U_{2k}$ is open and dense in $S$; write $V = S \cap O$ with $O \subseteq \mathbb{N}^{\mathbb{N}}$ open. Then $\overline{S} \setminus O$ is closed and nowhere dense in $\mathbb{N}^{\mathbb{N}}$ (any nonempty open subset of $\overline{S} \setminus O$ meets $S$ and hence meets the dense open set $V \subseteq O$). Because $S$ is a Luzin set, $S \setminus V \subseteq S \cap (\overline{S} \setminus O)$ is countable. If $S \setminus V$ is empty, choose any $U_{2k+1} \in \mathcal{U}_{2k+1}$; otherwise enumerate $S \setminus V$ (with repetitions if finite) as $(e_k)_{k \in \mathbb{N}}$ and choose $U_{2k+1} \in \mathcal{U}_{2k+1}$ containing $e_k$. Then $\{U_n : n \in \mathbb{N}\}$ covers $S$.

*Second category in itself.* If $S$ were meagre in itself, writing $S = \bigcup_{n \in \mathbb{N}} F_n$ with each $F_n$ nowhere dense in $S$ would make each $F_n$ nowhere dense in $\mathbb{N}^{\mathbb{N}}$ as well, so $S$ would be meagre in $\mathbb{N}^{\mathbb{N}}$, contradicting that $S$ is an uncountable Luzin set.

*Not Hurewicz.* Every bounded subset of $\mathbb{N}^{\mathbb{N}}$ is meagre in $\mathbb{N}^{\mathbb{N}}$, so $S$ is unbounded in $\mathbb{N}^{\mathbb{N}}$. As in the proof of the [Cohen-regime Rothberger non-Hurewicz theorem](cohen-regime-rothberger-not-hurewicz.md), no unbounded subset of $\mathbb{N}^{\mathbb{N}}$ is Hurewicz. $\blacksquare$
