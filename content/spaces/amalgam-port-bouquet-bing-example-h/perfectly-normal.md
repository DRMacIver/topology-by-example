---
value: true
status: lean
lean: TopologyByExample.LiphamPort.PortBing.perfectlyNormalSpace
---
## Proof

The space is [normal](normal.md), so it is enough to write each closed set $F \subseteq X$ as
the zero set of a continuous function. The closed subspace $S = B \cup K$ is the sum of $B$, which is
[perfectly normal](../bing-example-h/perfectly-normal.md), and the discrete space $K$; so there is a continuous $f \colon S \to [0, 1]$ with
zero set $F \cap S$.

For each $b$ let $A_b = P \cup \iota_b^{-1}(F)$, a closed subset of $Y$, and define a continuous function
on it by $f \circ \iota_b$ on $P$ and $0$ on $\iota_b^{-1}(F)$. Extend it to $h \colon Y \to [0, 1]$ and
put $g_b = h + (1 - h) \min\{1, \operatorname{dist}(\cdot, A_b)\}$. Then $g_b = h$ on $A_b$ and
$g_b > 0$ off $A_b$, so the zero set of $g_b$ is $\iota_b^{-1}(F)$. The function equal to $f$ on $S$ and
to $g_b \circ \iota_b^{-1}$ on each $\iota_b(Y \setminus P)$ is continuous on $X$ with zero set $F$. $\blacksquare$
