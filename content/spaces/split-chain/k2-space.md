---
value: true
status: lean
lean: TopologyByExample.UpperChain.generated
---
Let $U\subseteq X$ have open inverse image under every continuous map
from a compact Hausdorff space. Testing the inclusion of $K$, which is
[compact](../split-compactum/compact.md) and
[Hausdorff](../split-compactum/t2.md), shows that $U\cap K$ is open in $K$.

The rays give each point of $T$ a countable neighbourhood base.
If $U\cap T$ were not open in $T$, a sequence from $T\setminus U$ would
converge to a point of $U\cap T$. This would give a continuous map
from $\{0\}\cup\{1/n:n\ge1\}\subseteq\mathbb R$ to $X$ with inverse
image of $U$ equal to $\{0\}$, contradicting the test.

If $x\in U\cap K$, then for each $y\in T$ the constant sequence at $y$
converges to $x$. The same test gives $y\in U$. These are precisely
the conditions for $U$ to be open. $\blacksquare$
