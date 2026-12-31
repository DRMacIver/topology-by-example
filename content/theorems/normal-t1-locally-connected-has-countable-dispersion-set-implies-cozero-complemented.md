---
name: Normal T₁ locally connected spaces with a countable dispersion set are cozero complemented
kind: implication
hypotheses:
  - normal
  - t1
  - locally-connected
  - has-countable-dispersion-set
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.cozeroComplemented_of_normal_t1_locallyConnected_countableDispersionSet
---
## Statement

Every [normal](../properties/normal.md), [T₁](../properties/t1.md), [locally connected](../properties/locally-connected.md) space that [has a countable dispersion set](../properties/has-countable-dispersion-set.md) is [cozero complemented](../properties/cozero-complemented.md).

## Proof

Let $X$ be such a space, and let $D \subseteq X$ be a countable subset such that $X \setminus D$ is [totally disconnected](../properties/totally-disconnected.md).

*Step 1: Every point outside $\overline{D}$ is isolated, and $\overline{D}$ is open.* If $x \notin \overline{D}$, local connectedness gives an open connected neighbourhood $V$ of $x$ contained in $X \setminus \overline{D} \subseteq X \setminus D$. Since $X \setminus D$ is totally disconnected, $V = \{x\}$, so $\{x\}$ is open (and closed, because $X$ is T₁). It follows that $\overline{D}$ is open: if $x \in \overline{D}$, then the connected component $C$ of $x$ is an open neighbourhood of $x$ contained in $\overline{D}$, because any point $y \in C \setminus \overline{D}$ would be a clopen singleton, forcing $C = \{y\}$ and $x = y \notin \overline{D}$.

*Step 2: Constructing a cozero complement.* Let $U \subseteq X$ be a [cozero set](../glossary/zero-and-cozero-sets.md). Put $V_1 = (X \setminus \overline{D}) \setminus U$. Because $\overline{D}$ is open and $U$ is open, $V_1$ is closed; because every point of $X \setminus \overline{D}$ is isolated, $V_1$ is also open. Its characteristic function is continuous, so $V_1$ is a cozero set disjoint from $U$.

Consider the family $\mathcal{G}$ of all nonempty cozero sets $W \subseteq \overline{D}$ disjoint from $U$. By Zorn's lemma, there is a maximal pairwise disjoint subfamily $\mathcal{A} \subseteq \mathcal{G}$. Every $W \in \mathcal{A}$ is a nonempty open set meeting $\overline{D}$, hence meets $D$. Choosing a point of $W \cap D$ for each $W \in \mathcal{A}$ defines an injection $\mathcal{A} \to D$, so $\mathcal{A}$ is countable. Put $V_2 = \bigcup \mathcal{A}$. Index the sets in $\mathcal{A}$ by distinct natural numbers $n$ and choose a continuous real function $f_n$ with each corresponding set as its cozero set. The uniformly convergent sum $\sum_n 2^{-n}\min(1,|f_n|)$ is continuous and has cozero set $V_2$, even when the sum is empty. By construction $V_2$ misses $U$.

Set $V = V_1 \cup V_2$. Since the intersection of two zero sets is a zero set, $V$ is a cozero set disjoint from $U$. We show that $U \cup V$ is dense in $X$. Suppose for a contradiction that $x \notin \overline{U \cup V}$. If $x \notin \overline{D}$, then either $x \in U$ or $x \in V_1$, contradicting $x \notin \overline{U \cup V}$. Hence $x \in \overline{D}$. The set $F = \overline{U \cup V} \cup (X \setminus \overline{D})$ is closed and misses $\{x\}$ (which is closed since $X$ is T₁). By [Urysohn's lemma](urysohns-lemma.md), there is a continuous function $k : X \to \mathbb{R}$ with $k(x) = 0$ and $k = 1$ on $F$. Setting $g(y) = k(y) - 1$ defines a cozero set $W = \{y \in X : g(y) \ne 0\}$ containing $x$ and disjoint from $F$. In particular $W \subseteq \overline{D}$, $W$ is disjoint from $U$, and $W$ is disjoint from every $A \in \mathcal{A}$ (as $A \subseteq V_2 \subseteq F$). Then $\mathcal{A}\cup\{W\}$ strictly extends $\mathcal{A}$, contradicting maximality. $\blacksquare$
