---
name: Uncountable powers of the discrete naturals are not countably metacompact
kind: general
status: lean
lean: TopologyByExample.NaturalsPowerMetacompact.not_countablyMetacompactSpace_of_embedding
concerns:
  properties: [countably-metacompact]
references:
  - {source: aldaz-1997, locator: 'Theorem 3.15 and Corollary 3.16, pp. 290–291', note: 'The direct proof is credited there to M. E. Rudin.'}
---
## Statement

If $\omega_1$ injects into a set $J$, then the product $\mathbb{N}^J$ of discrete copies of $\mathbb{N}$ is not [countably metacompact](../properties/countably-metacompact.md).

## Proof

We first prove the result for $J = \omega_1$. For each $n \in \mathbb{N}$, let $F_n \subseteq \mathbb{N}^{\omega_1}$ consist of all functions whose fibres over $0, 1, \dots, n$ each have at most one point. Each $F_n$ is closed (a failure occurs at two distinct coordinates sharing a value in $\{0, \dots, n\}$, which is an open condition), and $F_0 \supseteq F_1 \supseteq \cdots$. Moreover, $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$, because any function in the intersection would inject $\omega_1$ into $\mathbb{N}$.

Suppose $U_n \subseteq \mathbb{N}^{\omega_1}$ are open sets with $F_n \subseteq U_n$ for every $n \in \mathbb{N}$. By the [decreasing-closed-set criterion](countably-metacompact-decreasing-closed-sets.md), it suffices to show that $\bigcap_{n \in \mathbb{N}} U_n$ is nonempty. Call a finite subset $p \subseteq \omega_1 \times \mathbb{N}$ a *good partial assignment* if it is the graph of an injective function on its finite domain $\operatorname{dom}(p) \subseteq \omega_1$.

Given any good partial assignment $p$ and any $n \in \mathbb{N}$, we find a good partial assignment $r \supseteq p$ such that for every countable set $C \subseteq \omega_1$, there exists a finite partial assignment $q \supseteq r$ whose cylinder $\{x \in \mathbb{N}^{\omega_1} : x(\gamma) = k \text{ for all } (\gamma, k) \in q\}$ is nonempty and contained in $U_n$, and whose domain satisfies $\operatorname{dom}(q) \cap C \subseteq \operatorname{dom}(r)$.

Indeed, for every ordinal $\alpha < \omega_1$ larger than all elements of $\operatorname{dom}(p)$, extend $p$ to a function $f_\alpha \in \mathbb{N}^{\omega_1}$ that is injective on $[0, \alpha]$ (possible because $[0, \alpha]$ is countable and $\operatorname{dom}(p)$ is finite) and equals $n + 1$ above $\alpha$. Then every fibre of $f_\alpha$ over $\{0, \dots, n\}$ lies inside $[0, \alpha]$, so $f_\alpha \in F_n \subseteq U_n$. Choose a finite partial assignment $q_\alpha \supseteq p$ satisfied by $f_\alpha$ whose cylinder lies in $U_n$. Applying the [finite-kernel lemma](finite-support-kernel.md) to the uncountable family $\{q_\alpha\}$ gives a finite kernel $r \subseteq \omega_1 \times \mathbb{N}$ such that for every countable set $B$ of indices and every countable subset $E \subseteq \omega_1 \times \mathbb{N}$, some $q_\alpha$ ($\alpha \notin B$) satisfies $r \subseteq q_\alpha$ and $q_\alpha \cap E \subseteq r$. Taking $E = p$ yields some $q_\alpha$ with $p = q_\alpha \cap p \subseteq r$, so $r$ extends $p$; choosing $\alpha$ large enough that $\operatorname{dom}(r) \subseteq [0, \alpha]$ shows that $r$ is satisfied by $f_\alpha$ and is therefore a good partial assignment. Taking $E = C \times \mathbb{N}$ gives the required avoidance property.

Starting with $R_0 = \emptyset$, apply the preceding step recursively to obtain an increasing sequence $R_0 \subseteq R_1 \subseteq \dots$ of good partial assignments, where $R_{n+1}$ is obtained from $R_n$ and $U_n$. Let $H = \bigcup_{n \in \mathbb{N}} R_n$; then $H$ is consistent and $\operatorname{dom}(H)$ is countable. Next, recursively choose finite partial assignments $q_n \supseteq R_{n+1}$ whose cylinders are nonempty and contained in $U_n$, avoiding at stage $n$ the countable set $C_n = \operatorname{dom}(H) \cup \bigcup_{k < n} \operatorname{dom}(q_k)$, so that $\operatorname{dom}(q_n) \cap C_n \subseteq \operatorname{dom}(R_{n+1})$. Then any two $q_k$ and $q_n$ agree on $\operatorname{dom}(H)$ (where both agree with $H$), and outside $\operatorname{dom}(H)$ their domains are disjoint. Hence $\bigcup_{n \in \mathbb{N}} q_n$ is consistent and extends to a function $x \in \mathbb{N}^{\omega_1}$, which lies in the cylinder of every $q_n$ and therefore in $\bigcap_{n \in \mathbb{N}} U_n$. Thus $\mathbb{N}^{\omega_1}$ is not countably metacompact.

For general $J$, an injection $e : \omega_1 \to J$ yields a continuous restriction map $r : \mathbb{N}^J \to \mathbb{N}^{\omega_1}$ given by $r(x)(\alpha) = x(e(\alpha))$, which has a continuous right inverse $s : \mathbb{N}^{\omega_1} \to \mathbb{N}^J$ extending functions by $0$ outside $e(\omega_1)$. Since countable metacompactness [passes to retracts](retract-countably-metacompact.md), $\mathbb{N}^J$ is not countably metacompact. $\blacksquare$
