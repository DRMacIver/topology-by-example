---
value: false
status: lean
lean: TopologyByExample.CountableSupportTop.not_compactlyGenerated
---
The singleton $\{J\}$ is not open. We show that its inverse image
$F$ is open under every continuous map $f:K\to X$ from a compact
Hausdorff space. For $i\in J$ put $V_i=\{t:i\in f(t)\}$, which is open.

Suppose $p\in F$ is in the closure of $K\setminus F$. Choose
$I\subseteq J$ of size $\aleph_1$ and, for each $i\in I$, a closed
neighbourhood $L_i$ of $p$ inside $V_i$. Then $\bigcap_{i\in I}L_i
\subseteq F$ since every proper support is countable. For each finite
$s\subseteq I$ choose $t_s\notin F$ in $\bigcap_{i\in s}L_i$.

For any $j\in J$ the compact set $K\setminus V_j$ is covered by the
complements of the $L_i$. A finite subcover gives $s$ with $t_s\in V_j$.
Thus $J$ is the union of the countable sets $f(t_s)$, of which there are
only $\aleph_1$. This contradicts $|J|=2^{\aleph_1}$. $\blacksquare$
