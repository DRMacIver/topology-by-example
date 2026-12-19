---
value: true
status: lean
lean: TopologyByExample.CubeBouquet.fixedPointProperty
---
Let $f \colon X \to X$ be continuous, and choose $m$ with $f(0) \in C_m$. Let $r \colon X \to C_m$ keep the
coordinates $(m, j)$ and set the others to $0$; it is continuous and maps every point outside $C_m$ to $0$. By
Brouwer's fixed-point theorem the map $r \circ f$ restricted to the cube $C_m \cong [0,1]^m$ has a fixed point
$v$. If $f(v) \in C_m$ then $f(v) = r(f(v)) = v$. Otherwise $v = r(f(v)) = 0$, so $f(v) = f(0) \in C_m$, a
contradiction. $\blacksquare$
