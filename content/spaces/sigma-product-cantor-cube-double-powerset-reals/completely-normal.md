---
value: false
status: lean
lean: TopologyByExample.FiniteBooleanPower.not_completelyNormal_large
---
Fix a countably infinite subset $J$ of $I$. Consider the families of
singletons $A=\{\{i\}:i\in J\}$ and $B=\{\{j\}:j\notin J\}$. Each singleton
has a neighbourhood requiring its own coordinate, which misses the opposite
family. Thus $A$ and $B$ are separated.

Suppose $U$ and $V$ are open neighbourhoods of $A$ and $B$, respectively.
For each $i\in J$ choose a basic neighbourhood of $\{i\}$ inside $U$.
Together these restrict only countably many coordinates. Choose $j$ outside
both those coordinates and $J$. A basic neighbourhood of $\{j\}$ inside
$V$ leaves some $i\in J$ unrestricted. Then $\{i,j\}\in U\cap V$. $\blacksquare$
