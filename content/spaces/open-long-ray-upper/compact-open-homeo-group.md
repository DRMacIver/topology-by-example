---
value: false
status: lean
lean: TopologyByExample.OpenLongRayUpper.not_compactOpenHomeoGroup
---
Pick points $a < b$ on the open long ray and an order automorphism $e_0$ carrying $a$ to $b$, and define $g(x) = \max(x, e_0(x))$. Then $g$ is an order automorphism — hence a homeomorphism for the upper-set topology — satisfying $x \le g(x)$ everywhere and $a < g(a)$. Because every open set in the upper-set topology is upward-closed, every compact-open subbasic neighbourhood of the identity also contains $g$. Yet the basic compact-open neighbourhood $\{f : f(a) \ge a\}$ of the identity does not contain $g^{-1}$, so inversion fails to be continuous at the identity. $\blacksquare$
