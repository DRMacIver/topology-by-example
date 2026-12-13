---
value: true
status: lean
lean: TopologyByExample.MediumCluster10.ultrafilterCofinite_paracompactSpace
---
## Proof

Let $\mathcal{U}_0$ be an open cover of the space. Choose one open set $U_0 \in \mathcal{U}_0$ containing $c_0$. Then $U_0$ contains all but finitely many core points, so finitely many additional sets $U_1, \dots, U_k \in \mathcal{U}_0$ cover all remaining core points. Every point not in $U_0 \cup \dots \cup U_k$ is an isolated point. Replacing those remaining points by their open singletons yields an open refinement consisting of finitely many sets $U_0, \dots, U_k$ together with pairwise disjoint singletons of isolated points not in $U_0$. Because $U_0$ meets none of those singletons, every core point has a neighbourhood ($U_0$ or its own $U_i$ intersected with the complement of the singletons) meeting only finitely many members of the refinement, and every isolated point has its singleton as a neighbourhood meeting only finitely many members. Hence the space is paracompact. $\blacksquare$
