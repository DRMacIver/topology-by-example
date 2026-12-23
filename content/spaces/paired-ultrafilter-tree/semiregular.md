---
value: true
status: lean
lean: instance
---
Let $x\in U^*$ with $U$ open in $T$. The space $T$ has a base of open and closed sets, by the proof that $X$ is [Hausdorff](t2.md). So there is an open and closed set $V$ with $x\subseteq V\subseteq U$. We show that the interior of $\overline{V^*}$ is contained in $V^*$. Let $W$ be open with $W^*\subseteq\overline{V^*}$. If $W^*\not\subseteq V^*$, then $W\setminus V$ is a nonempty open set. Since the [pairs are dense](results/pairs-dense.md), it contains a point $z$ with $\sigma(z)\in W\setminus V$. The point $\{z,\sigma(z)\}$ is in $W^*$, and its neighbourhood $(T\setminus V)^*$ is disjoint from $V^*$, a contradiction. Hence $X$ has a base of sets that are the interiors of their closures. $\blacksquare$
