---
value: false
status: lean
lean: TopologyByExample.Coloured.not_coreCompact
---
Let $U=\{p_0\}\cup I$, an open set, and let $V\subseteq U$ be open with
$p_0\in V$. We give an open cover of $U$ with no finite subfamily
covering $V$.

The set $I\setminus V$ is countable. Otherwise it would meet some support
of colour $0$ in infinitely many points, by the
[choice of the supports](index.md). So $V\cap I$ is uncountable and meets
some support $A_i$ of colour $1$ in infinitely many points. Supports of
colour $0$ meet $A_i$ in finite sets, so $W=\{p_0\}\cup(I\setminus A_i)$
is open. Cover $U$ by $W$ and the singletons of the points of $I$. A
finite subfamily contains only finitely many points of $V\cap A_i$.
$\blacksquare$
