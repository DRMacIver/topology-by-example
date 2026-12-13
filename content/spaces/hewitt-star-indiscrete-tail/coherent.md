---
value: true
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.coherentSpace
---
## Proof

The topology on $Y$ is the pullback of the Hausdorff topology on the Hewitt star condensation $B$ along the projection $\pi : Y \to B$ that identifies the anchor point and its twin. For any saturated subset $K \subseteq Y$, we have $K = \pi^{-1}(\pi(K))$ because the anchor point and its twin are topologically indistinguishable. If $K_1, K_2 \subseteq Y$ are compact saturated subsets, then $\pi(K_1)$ and $\pi(K_2)$ are compact in the Hausdorff space $B$, so $\pi(K_1) \cap \pi(K_2)$ is compact in $B$. Since every open cover of $K_1 \cap K_2 = \pi^{-1}(\pi(K_1) \cap \pi(K_2))$ consists of preimages of open sets in $B$, a finite subcover of $\pi(K_1) \cap \pi(K_2)$ pulls back to a finite subcover of $K_1 \cap K_2$. Therefore $Y$ is coherent. $\blacksquare$
