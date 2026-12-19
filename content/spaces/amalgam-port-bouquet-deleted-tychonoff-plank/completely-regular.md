---
value: true
status: lean
lean: TopologyByExample.LiphamPort.PortPlank.completelyRegularSpace
---
## Proof

Let $F \subseteq X$ be closed and $x \notin F$. If $x = \iota_b(y)$ with $y \notin P$, a
continuous function on $Y$ that is $1$ at $y$ and vanishes outside a small ball about $y$, transported
by $\iota_b$ and extended by $0$, separates $x$ from $F$ provided the closed ball misses
$P \cup \iota_b^{-1}(F)$.

Suppose that $x$ lies in $S = B \cup K$. The plank is a subspace of a compact Hausdorff space, hence
completely regular, and so is $S$; take a continuous $f \colon S \to [0, 1]$ with $f(x) = 1$ and $f = 0$
on $F \cap S$. For each $b$, the function equal to $f \circ \iota_b$ on $P$ and to $0$ on
$\iota_b^{-1}(F)$ is well defined and continuous on the closed set $P \cup \iota_b^{-1}(F)$; extend it
by Tietze's theorem to $g_b \colon Y \to [0, 1]$. The function equal to $f$ on $S$ and given by $g_b$
on the copy indexed by $b$ is continuous on $X$, equals $1$ at $x$ and vanishes on $F$. $\blacksquare$
