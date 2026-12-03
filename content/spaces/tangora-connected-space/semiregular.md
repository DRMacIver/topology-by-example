---
value: false
status: lean
lean: TopologyByExample.Tangora.not_semiregularSpace
---
## Proof

Fix an irrational $c \in C$. The set $E = \mathbb{Q} \cup \{c\}$ is open in Tangora's topology. Let $V \subseteq E$ be any Tangora open neighbourhood of $c$; we show that $V$ is not regular open in Tangora's topology (where closures and interiors below are taken in Tangora's topology).

Since $c \in V$ and $V$ is Tangora open, there is a Euclidean open interval $J$ containing $c$ such that $\{c\} \cup (J \cap \mathbb{Q}) \subseteq V$. For every $y \in J$, each basic Tangora neighbourhood of $y$ contains $J' \cap A$, $J' \cap B$, or $J' \cap \mathbb{Q}$ for some Euclidean open interval $J' \subseteq J$ containing $y$; because $A$ and $B$ are dense in the Euclidean topology, every such neighbourhood meets $J \cap \mathbb{Q} \subseteq V$. Hence $J \subseteq \overline{V}$.

Because $J$ is Euclidean open, it is also open in Tangora's topology, so $J \subseteq \operatorname{int}(\overline{V})$. Since $J$ contains irrational points other than $c$, whereas $V \subseteq \mathbb{Q} \cup \{c\}$, we have $V \ne \operatorname{int}(\overline{V})$. Thus $E$ contains no regular open neighbourhood of $c$, so Tangora's space is not semiregular. $\blacksquare$
