---
value: false
status: lean
lean: TopologyByExample.MengerMore.sorgenfrey_omega
---
The square of any $\omega$-Lindelöf space $X$ is Lindelöf. To see this, let $\mathcal U$ be an open cover of $X^2$. Consider all open $V\subseteq X$ such that $V^2$ is covered by finitely many members of $\mathcal U$. Every finite $F\subseteq X$ lies in such a $V$. Indeed, choose an open rectangle about each $(x,y)\in F^2$ inside some member of $\mathcal U$. For each $x\in F$ intersect the first factors of all rectangles chosen at $(x,y)$ and the second factors of all rectangles chosen at $(y,x)$. The union of the resulting neighbourhoods of the points of $F$ works.

If $X$ itself qualifies, we have a finite subcover. Otherwise these $V$ form an $\omega$-cover. Choose a countable $\omega$-subcover. Its members' squares cover $X^2$ since each pair of points lies in a common member. Taking finitely many members of $\mathcal U$ for each such square gives a countable subcover.

The [Sorgenfrey plane](../sorgenfrey-plane/index.md) is not Lindelöf, so the line cannot be $\omega$-Lindelöf. $\blacksquare$
