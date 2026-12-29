---
value: true
status: lean
lean: instance
---
Let $x\in U$ with $U$ open. We find a compact open neighbourhood
of $x$ inside $U$.

*At $p$ or $d_n$* the finite open set $\{p,x\}$ suffices.

*At $y_A$* take
$$
\{p,y_A\}\cup\{d_n\in U:n\in A\}.
$$
This set is open, and any open set containing $y_A$ covers all
but finitely many of its points.

*At a marker $z$* let $F=\{A\in\mathcal A:y_A\notin U\}$.
Keep $z$ and every marker of strictly greater level. Discard all
other markers from $U$ and remove every $d_n$ with $n\in\bigcup F$.
Call the resulting set $K$. Since $F$ is finite, almost disjointness
ensures that each $B\in\mathcal A\setminus F$ meets $\bigcup F$
in only finitely many indices. Each retained marker still has
all higher markers in $K$. Thus $K$ is open.

Given a cover of $K$ by open subsets of the space, choose one member
at $z$. It covers every marker in $K$ and misses only finitely many
row points in $K$. Cover those by finitely many further members.
If infinitely many $d_n$ in $K$ remain uncovered, some $A\in\mathcal A$
meets their index set infinitely. No such index lies in $\bigcup F$,
so $A\notin F$. Thus $y_A\in K$, and a chosen member at $y_A$ covers
all but finitely many $d_n$ with $n\in A$, a contradiction. Finitely
many further members complete the cover. $\blacksquare$
