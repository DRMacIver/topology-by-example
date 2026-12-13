---
value: false
status: lean
lean: TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.not_countablyParacompactSpace
---
Suppose for contradiction that the global refinement is countably paracompact. Given any decreasing sequence $(F_n)_{n \in \mathbb{N}}$ of originally closed subsets of $Y$ with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$, the sets $F_n$ remain closed in the refined topology. By Ishikawa’s characterisation of countable paracompactness, there exist refined-open sets $U_n \supseteq F_n$ whose refined closures satisfy $\bigcap_{n \in \mathbb{N}} \overline{U_n} = \emptyset$. For each $n$ and each $x \in F_n$, there is an originally open neighbourhood $O_{n, x}$ of $x$ whose original closure lies in $\overline{U_n}$. Setting $P_n = \bigcup_{x \in F_n} O_{n, x}$ gives originally open supersets $P_n \supseteq F_n$ with $\bigcap_{n \in \mathbb{N}} P_n \subseteq \bigcap_{n \in \mathbb{N}} \overline{U_n} = \emptyset$. This would make $Y$ originally countably metacompact, contradicting that its originally closed subspace $\mathbb{N}^{[0, 1]}$ is not countably metacompact. $\blacksquare$
