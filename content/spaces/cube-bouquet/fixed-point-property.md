---
value: true
status: lean
lean: TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses.BouquetOfCubes.fixedPointProperty
---
Let $f \colon X \to X$ be continuous, and choose $n$ with $f(0) \in C_n$. Let $r \colon X \to C_n$ keep
the coordinates in $B_n$ and set the others to $0$; it is continuous and maps every point outside $C_n$
to $0$. By Brouwer's fixed-point theorem the map $r \circ f$ restricted to the cube
$C_n \cong [0,1]^{n+1}$ has a fixed point $v$. If $f(v) \in C_n$ then $f(v) = r(f(v)) = v$. Otherwise
$v = r(f(v)) = 0$, so $f(v) = f(0) \in C_n$, a contradiction. $\blacksquare$
