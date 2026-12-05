---
value: true
status: lean
lean: TopologyByExample.CompactDispersionCantor.compactSpace
---
## Proof

Every open set $U \in \tau$ of $Y$ is open in the product topology on $C \times C$: for any $(x, y) \in U$, taking the witnessing open sets $A \ni x$, $B \ni y$, and $J \ni g(y)$, the product neighbourhood $A \times (B \cap g^{-1}(J))$ of $(x, y)$ lies inside $U$. Thus the identity map from $C \times C$ with the product topology to $(Y, \tau)$ is continuous. Since $C \times C$ is compact by Tychonoff's theorem, $Y$ is compact, and its continuous quotient image $X = q(Y)$ is compact. $\blacksquare$
