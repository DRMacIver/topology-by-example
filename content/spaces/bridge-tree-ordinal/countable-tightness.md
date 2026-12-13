---
value: true
status: lean
lean: TopologyByExample.BridgeProfiles.OrdinalSeed.countablyTightSpace
---
## Proof

In the bridge $H$, every subset is the union of a subset of $\{e\}$ with countably many subsets of the second-countable copies $Z \times \{n\}$, each of which has a countable dense subset; hence $H$ is countably tight. The starting space $S$ (the ordinal space $\omega_1$) is first countable and therefore countably tight. Given any subset $A$ of the bridge tree, let $A'$ be the set of points lying in the closure of some countable subset of $A$. For any continuous map $f \colon Y \to X$ from a countably tight space $Y$, if $y \in \overline{f^{-1}(A')}$, choose a countable $D \subseteq f^{-1}(A')$ with $y \in \overline{D}$, and for each $d \in D$ choose a countable $C_d \subseteq A$ with $f(d) \in \overline{C_d}$. Then $C = \bigcup_{d \in D} C_d$ is a countable subset of $A$ with $D \subseteq f^{-1}(\overline{C})$, so $f(y) \in \overline{C}$ and hence $y \in f^{-1}(A')$. Thus $f^{-1}(A')$ is closed for the inclusion of $S$ and for every bridge attachment, so $A'$ is closed in the final topology and contains $\overline{A}$. $\blacksquare$
