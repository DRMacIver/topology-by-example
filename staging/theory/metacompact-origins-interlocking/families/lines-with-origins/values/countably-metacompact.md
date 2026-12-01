---
property: countably-metacompact
value: true
status: lean
lean: TopologyByExample.LineWithOrigins.countablyMetacompactSpace
---
If there are no origins, the space is empty. Otherwise fix one sheet
$\varphi_i:\mathbb R\to X$, let $\pi:X\to\mathbb R$ be the projection, and
let $O=\pi^{-1}\{0\}$ be the set of origins.

For a closed set $A\subseteq X$, the set $B=\varphi_i^{-1}(A)$ is closed in
$\mathbb R$. Away from the origins all sheets agree, so
$$A=(\pi^{-1}(B)\cap O^c)\cup(O\cap T^c),$$
where $T$ is the set of origins not in $A$. Every set of origins is closed.
Both $\pi^{-1}(B)$ and $O$ are countable intersections of open sets, since
closed subsets of $\mathbb R$ have that property and $\pi$ is continuous.
The sets $O^c$ and $T^c$ are open. Finite unions and finite intersections
preserve the property of being a countable intersection of open sets, so
$A$ has that property as well.

The [closed-set criterion](../../../theorems/closed-gdelta-implies-countably-metacompact.md)
therefore gives countable metacompactness. $\blacksquare$
