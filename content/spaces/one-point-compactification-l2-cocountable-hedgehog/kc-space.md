---
value: false
status: lean
lean: TopologyByExample.SatW2CocountableHedgehog.not_kcSpace
---
## Proof

Let $E = \{(0, (\alpha, 1)) : \alpha < \omega_1\} \subseteq \mathbb{R}^{\mathbb{N}} \times S$ be the set of spine endpoints over $0 \in \mathbb{R}^{\mathbb{N}}$, and put $K = E \cup \{\infty\} \subseteq X^*$.

*Claim 1: $K$ is compact.* Every compact subset $L \subseteq S$ contains at most finitely many spine endpoints $(\alpha, 1)$: otherwise an infinite sequence $(\alpha_n, 1) \in L$ would have no finite subcover in the open cover consisting of $\{p\} \cup \bigcup_n (\{\alpha_n\} \times (0, \tfrac{1}{2})) \cup \bigcup_{\beta \notin \{\alpha_n\}} J_\beta$ together with the individual spines $J_\beta$. Given any open cover of $K$, pick a member $U_0$ containing $\infty$; its complement in $\mathbb{R}^{\mathbb{N}} \times S$ is compact, so its projection to $S$ is compact and meets $\{(\alpha, 1) : \alpha < \omega_1\}$ in a finite set. Hence $K \setminus U_0$ is finite, and finitely many further members cover it.

*Claim 2: $K$ is not closed.* Every open neighbourhood of $(0, p)$ in $\mathbb{R}^{\mathbb{N}} \times S$ contains $W_1 \times W_2$ with $0 \in W_1$ and $p \in W_2$. By definition of the topology on $S$, $W_2$ contains all of $J_\alpha$ for all $\alpha < \omega_1$ outside a countable set, so $(0, (\alpha, 1)) \in (W_1 \times W_2) \cap K$ for some $\alpha$. Thus $(0, p) \in \overline{K} \setminus K$. $\blacksquare$
