---
value: false
status: lean
lean: TopologyByExample.PairedPixleyRoy.not_hasCountableDispersionSet
---
Let $D\subseteq X$ be countable. We show that $X\setminus D$ is connected. Since $X$ is [uncountable](cardinality-c.md), $X\setminus D$ has more than one point, and so it is not totally disconnected.

The union $D'\subseteq Z$ of the points in $D$ is countable. Suppose that $X\setminus D\subseteq A\cup B$, where $A$ and $B$ are open and both meet $X\setminus D$. There are nonempty open sets $U,V\subseteq Z$ with $U^*\subseteq A$ and $V^*\subseteq B$. By the choice of $\sigma$ there is a $z\in U\setminus D'$ with $\sigma(z)\in V$. The point $x=\{z,\sigma(z)\}$ is not in $D$, so it is in $A$ or in $B$. Suppose that $x\in A$; the other case is similar. There is an open $W\subseteq Z$ with $x\in W^*\subseteq A$. The set $W\cap V$ is open and contains $\sigma(z)$. So it contains a point $y\notin D'$ with $\sigma(y)\in W\cap V$. The point $\{y,\sigma(y)\}$ lies in $W^*\cap V^*\subseteq A\cap B$ and not in $D$. $\blacksquare$
