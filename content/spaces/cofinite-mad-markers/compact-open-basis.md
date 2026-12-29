---
value: true
status: lean
lean: instance
---
Let $x\in U$ with $U$ open. For $x=p$ or $x=d_n$ the finite open
set $\{p,x\}$ suffices.

If $x$ is a row point or a marker, put
$$
F=\{A\in\mathcal A:y_A\notin U\},\qquad
K=U\setminus\{d_n:n\in\bigcup F\}.
$$
The family $F$ is finite. Each $B\in\mathcal A\setminus F$ meets
$\bigcup F$ in a finite set by almost disjointness. Thus $K$ is
open and still contains $x$.

Given a cover of $K$ by open subsets of the space, take one member
at $x$ and finitely many others to cover the remaining row points
and markers in $K$. If infinitely many $d_n$ in $K$ remain
uncovered, some $A\in\mathcal A$ meets their index set infinitely.
No such index lies in $\bigcup F$, so $A\notin F$. Thus $y_A\in K$,
and a chosen member at $y_A$ covers all but finitely many $d_n$
with $n\in A$, a contradiction. Finitely many further members
complete the cover. $\blacksquare$
