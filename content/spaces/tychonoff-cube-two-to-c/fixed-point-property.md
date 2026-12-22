---
value: true
status: lean
lean: TopologyByExample.TychonoffCubeTwoToC.fixedPointProperty
---
Let $f$ be a continuous self-map of the cube. For a finite set $F$ of coordinates, extend each point of $[0,1]^F$ by zero in the other coordinates, apply $f$ and project back to $[0,1]^F$. By Brouwer's theorem this self-map of $[0,1]^F$ has a fixed point. Hence the closed set $C_F$ of all points $x$ such that $f(x)$ and $x$ agree on $F$ is nonempty. Since $C_{F\cup G}\subseteq C_F\cap C_G$, compactness gives a point in every $C_F$. It is a fixed point of $f$. $\blacksquare$
