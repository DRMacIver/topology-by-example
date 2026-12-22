---
value: false
status: lean
lean: TopologyByExample.TwinCantor.not_sigmaCompactSpace
---
Suppose that the space is a union of compact sets $K_n$. The set $R$ is closed, so each
$K_n\cap R$ is compact, also in the coarser topology of $C$, where it is therefore closed.
It has empty interior in $C$ because $D_0$ is dense in $C$. Singletons also have empty interior in $C$.
Thus $C$ is the union of the countably many closed sets $K_n\cap R$ and $\{x\}$ for
$x\in D_0\cup D_1$, each with empty interior. This contradicts the Baire category theorem. $\blacksquare$
