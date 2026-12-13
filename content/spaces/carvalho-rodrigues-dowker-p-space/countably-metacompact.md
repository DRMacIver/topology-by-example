---
value: false
status: lean
lean: TopologyByExample.Spaces.CarvalhoRodriguesDowker.not_countablyMetacompactSpace
references:
- {source: carvalho-rodrigues-2026-dowker-aleph2, locator: "Proposition 6.14"}
---
For each $n \in \mathbb{N}$, let $F_n = \{(\alpha, j) \in X : j < -n\}$. Each $F_n$ is closed in $X$ because the sets $\{(\alpha, j) : j \ge -n\}$ are open in $\omega_2 \times \mathbb{Z}$, the sequence $(F_n)$ is decreasing with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$, and each $F_n$ is big in $\omega_2 \times \mathbb{Z}$.

Suppose towards a contradiction that $X$ is countably metacompact. Then there are open sets $U_n \supseteq F_n$ in $X$ with $\bigcap_{n \in \mathbb{N}} U_n = \emptyset$. For each $n$, the closed set $X \setminus U_n$ is disjoint from the big closed set $F_n$, so by the choice of $X$ it is not big and hence lies below some ordinal $\beta_n < \omega_2$. Taking $\beta < \omega_2$ strictly above every $\beta_n$ yields $X = \bigcup_{n \in \mathbb{N}} (X \setminus U_n) \subseteq L_\beta$, contradicting that $X$ is big. $\blacksquare$
