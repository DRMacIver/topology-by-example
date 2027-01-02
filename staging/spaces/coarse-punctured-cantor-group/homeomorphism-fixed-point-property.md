---
value: true
status: lean
lean: TopologyByExample.TamePieces.homeomorphismFixedPointProperty
---
Let $g$ be a homeomorphism of $C$ with $g(0)=0$ for which $D=\{x+g(x):x\in C\}$ is finite. We show that $g$
fixes all points of a neighbourhood of $0$. This gives a fixed point for the homeomorphisms of $W$ by
[their description](results/homeomorphisms.md).

The map $x\mapsto x+g(x)$ is continuous and has the value $0$ at $0$. The set $D\setminus\{0\}$ is finite and hence closed. So there is a
cylinder $[0]_n$ on which $x+g(x)\notin D\setminus\{0\}$, that is, $g(x)=x$. It contains points different from
$0$. $\blacksquare$
