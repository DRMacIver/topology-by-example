---
value: false
status: lean
lean: TopologyByExample.AlexandroffSquare.not_firstCountableTopology
---
## Proof

Suppose $V_1, V_2, \dots$ is a countable base of neighbourhoods of $(0, 0)$. Since
[horizontal lines converge to the diagonal](results/horizontal-convergence.md), each $V_n$ contains
$(x, 0)$ for all but finitely many $x$, so all but countably many $x$ have $(x, 0) \in \bigcap_n
V_n$. Since $X$ is [Hausdorff](t2.md), the intersection of a base of neighbourhoods of $(0, 0)$ is
$\{(0, 0)\}$. So all but countably many $x$ satisfy $x = 0$, which is false, since $[0, 1]$ is
uncountable. $\blacksquare$
