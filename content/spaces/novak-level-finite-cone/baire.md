---
value: false
status: lean
lean: TopologyByExample.NovakCones.not_baireSpace_novakFinCone
---
Since $E$ [is not a Baire space](../novak-level-space/baire.md), there are dense open sets $D_n\subseteq E$ and a nonempty open set $U\subseteq E$ with $U\cap\bigcap_nD_n=\emptyset$. The sets $C\cap\Box D_n$ are open in $C$. They are dense: let $V\subseteq E$ be open with $C\cap\Box V\ne\emptyset$. Then $V\ne\emptyset$, so there is a point $x\in V\cap D_n$, and $\{x\}\in C\cap\Box V\cap\Box D_n$.

The open set $C\cap\Box U$ is not empty. An element of $C\cap\Box U\cap\bigcap_n\Box D_n$ would be a nonempty subset of $U\cap\bigcap_nD_n=\emptyset$. $\blacksquare$
