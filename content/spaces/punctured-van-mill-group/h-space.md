---
value: false
status: lean
lean: TopologyByExample.VanMill.Punctured.not_hSpace
---
Suppose $\mu$ were an H-space multiplication with unit $e$. Since $P$ is
[totally path disconnected](punctiform.md), a homotopy cannot move any
point. Thus $\mu(x,e)=\mu(e,x)=x$ for all $x$.

Choose distinct $x,y$ different from $e$. The continuous maps
$z\mapsto\mu(x,z)$ and $z\mapsto\mu(z,y)$ both move $e$, so both are
[constant](results/self-maps.md). Evaluating at $e$ gives their respective
values $x$ and $y$, yet both take the value $\mu(x,y)$. $\blacksquare$
