---
value: false
status: lean
lean: TopologyByExample.MarkedInterval.not_countablyMetacompact
---
Consider any open cover refining the countable cover by the $U_n$.
For each $x\in Q_n$ choose a member $A_x$ of the refinement containing
$x$. It must refine $U_n$, since $x$ has only the marker $n$. There
is an ordinary open neighbourhood $V_x$ of $x$ with
$V_x\cap U_n\subseteq A_x$.

The ordinary open set $W_n=\bigcup_{x\in Q_n}V_x$ contains $Q_n$,
so it is dense. By the Baire category theorem there is a point of
$G$ in all the $W_n$, since the complement of $G$ is countable.
This point lies in some $A_x$ with $x\in Q_n$ for each $n$. These
members of the refinement are distinct, since none can meet two
different $Q_n$. Thus the refinement is not point-finite. $\blacksquare$
