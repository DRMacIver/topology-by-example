---
value: false
status: lean
lean: TopologyByExample.Sides.not_regularSpace
lean_proof: TopologyByExample.halfSides.not_regularSpace
---
The set $\{\infty\}\cup H^+$ is a neighbourhood of $\infty$. Let $F$ be a closed neighbourhood of $\infty$. There is a compact set $K\subseteq H$ with $H^+\setminus K\subseteq F$. The projection of $K$ to the long ray is compact, and hence it is bounded. So there is a $p\in L$ with $(p,0)\notin K$. The points $(p,1/n)$ converge to $(p,0)$ for $n\to\infty$, and almost all of them are in $H^+\setminus K$. So $(p,0)\in F$, and $F$ is not contained in $\{\infty\}\cup H^+$. $\blacksquare$
