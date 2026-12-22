---
value: false
status: lean
lean: TopologyByExample.NovakCones.not_baireSpace_novakCone
---
Since $E$ [is not a Baire space](../novak-level-space/baire.md), there are dense open sets $D_n\subseteq E$ and a nonempty open set $U\subseteq E$ with $U\cap\bigcap_nD_n=\emptyset$. The sets
$$
G_n=\{[x,t]:x\in D_n,\ t<1\}
$$
are open in the cone. They are dense: the preimage of a nonempty open set is a nonempty open subset of $E\times[0,1]$, so it meets the dense set $D_n\times[0,1)$. The nonempty open set $\{[x,t]:x\in U,\ t<1\}$ does not meet $\bigcap_nG_n$. $\blacksquare$
