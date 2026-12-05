---
value: true
status: lean
lean: TopologyByExample.CHBouquet.Ordinal.countablyMetacompactSpace
lean_proof: TopologyByExample.CHBouquet.Ordinal.countablyMetacompactSpace required_pos_ch
---
## Proof

Let $F_n$ be decreasing closed sets with empty intersection. The space $Z$ is countably metacompact, since the countable ordinals are countably compact and the other summand is discrete. Enclose $F_n\cap Z$ in decreasing open sets $U_n$ with empty intersection. In each metric copy enlarge the inverse image of $F_n$ by all ports selected by $U_n$. These closed sets still decrease to the empty set. Countable metacompactness of the copy gives open envelopes with empty intersection. Remove the unselected ports from each envelope so its trace agrees with $U_n$. The envelopes glue to open sets containing $F_n$ with empty intersection, which is the open-envelope characterization of countable metacompactness. $\blacksquare$
