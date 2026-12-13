---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionBernstein.not_semiregularSpace
---
## Proof

Consider the open neighbourhood $U_0 = B \cup \{0\}$ of $0 \in \mathbb{N}$ in $Y = B \sqcup \mathbb{N}$. Any open neighbourhood $V$ of $0$ satisfies $B \subseteq V$. Since every open neighbourhood of any $n \in \mathbb{N}$ contains $B$, we have $\overline{V} = Y$, and therefore $\operatorname{int}(\overline{V}) = Y \not\subseteq U_0$ (as $1 \notin U_0$). Hence the regular open sets do not form a basis at $0$, so $Y$ is not semiregular. $\blacksquare$
