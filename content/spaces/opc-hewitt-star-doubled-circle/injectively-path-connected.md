---
value: true
status: lean
lean: TopologyByExample.OpcHewittStarDoubledCircle.injectivelyPathConnectedSpace
---
## Proof

Any two distinct points of $Y$ are joined by an injective path in $Y$ (since [$Y$ is injectively path connected](../hewitt-star-doubled-circle/injectively-path-connected.md)), which remains an injective path in $X$.

Every point $a \in Y$ has an end of some corkscrew copy $c_i : T \to Y$ attached to it (an upper end $a^+$ when $a$ is not the anchor, and a lower end $a^-$ when $a$ is the anchor). Applying the corkscrew-ray construction to an open injectively path connected neighbourhood of that end in $T$ yields an injective continuous path in $X$ from $a$ to $\infty$, and reversing it joins $\infty$ to $a$. Hence $X$ is injectively path connected. $\blacksquare$
