---
value: false
status: lean
lean: TopologyByExample.BernsteinLadderTree.not_strategicMenger
---
Let $Y$ be the [ladder tree](../ladder-tree/index.md), built with the same branches $b_\delta$. Its points are the nodes and
the branches. The second player has [no winning strategy](../ladder-tree/strategically-menger.md) in the Menger game on $Y$.
We show that a winning strategy on $X$ would give one on $Y$.

For $u\subseteq Y$ let $u'\subseteq X$ consist of the points of $u$, all leaves and all shared points. If $u$ is open in
$Y$, then $u'$ is open in $X$. Indeed, for a node $t\in u$ all but finitely many sets $[t\alpha]$ satisfy
$[t\alpha]\cap Y\subseteq u$ and hence $[t\alpha]\subseteq u'$, and [finite sets are small](index.md).

If $\mathcal U$ is a nonempty open cover of $Y$, then $\{u':u\in\mathcal U\}$ is an open cover of $X$. So the second player
on $Y$ can translate each cover played there to $X$, apply the winning strategy, and answer with the corresponding sets
$u=u'\cap Y$. The answers on $X$ cover $X$, so the answers on $Y$ cover $Y$. $\blacksquare$
