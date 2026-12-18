---
value: false
status: lean
lean: TopologyByExample.UltrafilterCubeExtension.not_countableHomeomorphismGroup
---
Call a coordinate $(S,q)$ of $Y$ *central* if $S=\emptyset$. The set $\emptyset$ is small, and
no face $K_p$ constrains a central coordinate, because $p\notin\emptyset$.

For $A\subseteq P$ let $\varphi_A\colon Y\to Y$ change the value of every central coordinate
$(\emptyset,q)$ with $q\in A$ and leave all other coordinates fixed. It is a homeomorphism of the
cube and an involution. Since the faces do not constrain central coordinates, $\varphi_A$ maps
each $K_p$ onto itself. Extend $\varphi_A$ to $X$ by fixing every $a_p$. This map $\Phi_A$ is a
bijection with $\Phi_A^{-1}=\Phi_A$. It is continuous: the preimage of an open set of $Y$ is open in
$Y$, and the preimage of a basic neighbourhood $\{a_p\}\cup(V\setminus K_p)$ is
$\{a_p\}\cup(\varphi_A^{-1}(V)\setminus K_p)$, where $\varphi_A^{-1}(V)$ is open and contains
$K_p$. Hence $\Phi_A$ is a homeomorphism of $X$.

If $A\ne A'$, choose $q$ in their symmetric difference. The image of $0$ under $\Phi_A$ has
value $1$ at $(\emptyset,q)$ exactly when $q\in A$, so $\Phi_A(0)\ne\Phi_{A'}(0)$. Thus
$A\mapsto\Phi_A$ is injective on the set of all subsets of $P$. As $P$ is infinite, this set is
uncountable, and so the homeomorphism group of $X$ is uncountable. $\blacksquare$
