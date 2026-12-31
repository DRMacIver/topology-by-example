---
value: true
status: lean
lean: TopologyByExample.PathlessConeVaughan.omegaBounded
---
Define the collapse map $q : V \times K \to C_K(V)$ by $q(x, 0_K) = v$ and $q(x, t) = (x, t)$ for $t > 0_K$. This map is continuous: on the open set $V \times (K \setminus \{0_K\})$ it is the open inclusion of the cylinder, and at any $(x, 0_K)$ the preimage of any strip $\{w \in C_K(V) : h(w) < \varepsilon\}$ ($\varepsilon > 0_K$) contains the open neighbourhood $V \times \{s \in K : s < \varepsilon\}$.

Let $S \subseteq C_K(V)$ be countable, and fix a point $x_0 \in V$. Let $A \subseteq V$ consist of $x_0$ together with the first coordinates of all cylinder points in $S$. Then $A$ is countable, so $\overline{A}$ is compact in $V$ because Vaughan's space is [ω-bounded](../vaughan-space/omega-bounded.md). Since $K$ is [completely linearly orderable](../lexicographic-hilbert-cube/complete-linearly-orderable.md) and hence [compact](../../theorems/complete-linearly-orderable-implies-compact.md), the product $\overline{A} \times K$ is compact, and therefore $C = q(\overline{A} \times K)$ is a compact subset of $C_K(V)$ containing $S$. Because $C_K(V)$ is [Hausdorff](tychonoff-space.md), $C$ is closed, so $\overline{S} \subseteq C$ is compact. $\blacksquare$
