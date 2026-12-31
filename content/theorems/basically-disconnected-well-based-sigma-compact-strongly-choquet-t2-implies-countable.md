---
name: Basically disconnected well-based σ-compact strongly Choquet Hausdorff spaces are countable
kind: implication
hypotheses:
  - basically-disconnected
  - well-based
  - sigma-compact
  - strongly-choquet
  - t2
conclusion: countable
status: lean
lean: TopologyByExample.countable_discrete_of_basicallyDisconnected_wellBased_sigmaCompact_stronglyChoquet_t2
lean_proof: (TopologyByExample.countable_discrete_of_basicallyDisconnected_wellBased_sigmaCompact_stronglyChoquet_t2).1
---
## Statement

Every [basically disconnected](../properties/basically-disconnected.md), [well-based](../properties/well-based.md), [σ-compact](../properties/sigma-compact.md), [strongly Choquet](../properties/strongly-choquet.md), [Hausdorff](../properties/t2.md) space is [countable](../properties/countable.md).

## Proof

A basically disconnected space is a
[zero-set F-space](basically-disconnected-implies-zero-set-f-space.md)
and hence an [F-space](zero-set-f-space-implies-f-space.md).
Being well-based, $X$ is [radial](well-based-implies-radial.md)
and hence [pseudoradial](radial-implies-pseudoradial.md). Thus
[every cozero set is closed](pseudoradial-f-space-closed-cozeros.md).

Because $X$ is [strongly Choquet](strongly-choquet-implies-baire.md), it is a Baire space. Write $X = \bigcup_{n \in \mathbb{N}} K_n$ with each $K_n$ compact (hence closed, as $X$ is Hausdorff). For each $n$, the open set $(X \setminus K_n) \cup \operatorname{int}(K_n)$ is dense in $X$, so by the Baire property the union $\bigcup_n \operatorname{int}(K_n)$ is dense in $X$.

Let $S$ be the set of isolated points of $X$. We show that $\operatorname{int}(K_n) \subseteq S$ for every $n$. Fix $x \in \operatorname{int}(K_n)$. Since $K_n$ is compact Hausdorff, it is normal, so Urysohn's lemma supplies a continuous function $f : K_n \to [0, 1]$ with $f(x) = 1$ and $f = 0$ on $K_n \setminus \operatorname{int}(K_n)$. Extending $f$ by $0$ on $X \setminus \operatorname{int}(K_n)$ yields a continuous function $\tilde{f} : X \to \mathbb{R}$ by the pasting lemma on the closed sets $K_n$ and $X \setminus \operatorname{int}(K_n)$. Set $C = \tilde{f}^{-1}(\{1\})$. Then $C$ is closed in $X$ and contained in the compact set $K_n$, so it is compact. Also $x \in C \subseteq \operatorname{int}(K_n)$, and $X \setminus C = \{y \in X : \tilde{f}(y) - 1 \ne 0\}$ is a cozero set and therefore closed; hence $C$ is clopen.

Every zero set in $C$ is open in $C$: given a continuous function $g : C \to \mathbb{R}$, extending $g$ by $0$ on $X \setminus C$ produces a continuous function $\tilde{g} : X \to \mathbb{R}$ whose cozero set is closed in $X$, so $g^{-1}(\{0\})$ is open in $C$. Moreover, $C$ is compact Hausdorff (hence normal), so for any sequence of open sets $(U_k)_{k \in \mathbb{N}}$ in $C$ and any $y \in \bigcap_k U_k$, Urysohn's lemma gives continuous functions $g_k : C \to [0, 1]$ with $g_k(y) = 0$ and $g_k = 1$ on $C \setminus U_k$. Putting $h = \sum_{k=0}^\infty 2^{-(k+1)} g_k$ yields a continuous function on $C$ whose zero set $h^{-1}(\{0\})$ is open in $C$ and satisfies $y \in h^{-1}(\{0\}) \subseteq \bigcap_k U_k$. Thus $C$ is a compact T₁ P-space, hence finite. Since $C$ is open in $X$ and $X$ is T₁, $\{x\} = C \setminus (C \setminus \{x\})$ is open, so $x \in S$.

Therefore $S$ is dense in $X$. Next, every countable subset $A \subseteq S$ is a cozero set: each singleton $\{a\}$ ($a \in A$) is clopen, so its indicator function is continuous, and a weighted sum of indicator functions over an enumeration of $A$ (or the constant $0$ if $A = \emptyset$) is continuous with cozero set $A$. Since every cozero set is closed, every countable subset of $S$ is closed in $X$.

For each $n$, the intersection $K_n \cap S$ must be finite: otherwise it would contain a countably infinite subset $A$, which is closed in $X$ (hence closed in compact $K_n$, so compact) and discrete (being a subset of $S$), contradicting compactness. Thus $S = \bigcup_{n \in \mathbb{N}} (K_n \cap S)$ is countable. Being a countable subset of $S$, $S$ is closed in $X$; being dense in $X$, we have $X = S$, so $X$ is countable. $\blacksquare$
