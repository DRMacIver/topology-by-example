---
value: true
status: lean
lean: TopologyByExample.SigmaLexHilbertCube.preconnectedSpace
---
For each finite subset $F \subseteq \mathbb{R}$, the face $K_F = \{f \in X : \operatorname{supp}(f) \subseteq F\}$ is homeomorphic to $K^F$, which is connected because $K$ is [connected](../lexicographic-hilbert-cube/connected.md). Every $K_F$ contains $0_X$, so their union $U = \bigcup_{F \text{ finite}} K_F$ is connected. Moreover, every basic open neighbourhood of any $f \in X$ constrains only finitely many coordinates $F \subseteq \mathbb{R}$ and therefore contains the truncation of $f$ to $F$, which lies in $K_F \subseteq U$. Thus $U$ is dense in $X$, so $X = \overline{U}$ is connected. $\blacksquare$
