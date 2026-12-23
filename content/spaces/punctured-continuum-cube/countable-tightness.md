---
value: false
status: lean
lean: TopologyByExample.PuncturedContinuumCube.not_countablyTightSpace
---
Let $A$ be the set of all $x\in X$ with $x(i)\ne0$ for only countably many $i$, and let $u$ be the constant function $1$. A basic neighbourhood of $u$ restricts finitely many coordinates. The function that is $1$ at these coordinates and at one further coordinate and $0$ elsewhere belongs to $A$ and to this neighbourhood. So $u\in\overline A$.

Let $D\subseteq A$ be countable. The set of all $i$ with $x(i)\ne0$ for some $x\in D$ is countable, so there is $j\in I$ with $x(j)=0$ for all $x\in D$. The closed set $\{x\in X:x(j)=0\}$ contains $D$ but not $u$. So $u\notin\overline D$. $\blacksquare$
