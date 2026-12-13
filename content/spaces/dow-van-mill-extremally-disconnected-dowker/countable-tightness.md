---
value: false
status: lean
lean: TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_not_countablyTight
---
The space embeds [Rudin's Dowker space](../rudin-dowker-space/index.md) $R$. Since $R$ is not scattered, it is not discrete, so it has a non-isolated point $p$, whence $p \in \overline{R \setminus \{p\}}$. However, $R$ is a Hausdorff P-space, so every countable subset $C \subseteq R \setminus \{p\}$ is closed in $R$ (for each $x \notin C$, the countable intersection of open neighbourhoods of $x$ separating $x$ from each point of $C$ is an open neighbourhood of $x$ disjoint from $C$). Thus $p \notin \overline{C}$ for every countable $C \subseteq R \setminus \{p\}$, so $R$—and hence the ambient space—does not have [countable tightness](../../properties/countable-tightness.md). $\blacksquare$
