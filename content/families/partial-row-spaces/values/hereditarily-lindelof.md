---
property: hereditarily-lindelof
value: true
when: [hereditary]
status: lean
lean: TopologyByExample.InitialRows.hereditary
---
Let $S\subseteq X(L,D)$ and let $\mathcal U$ be a cover of $S$ by
open sets of $X(L,D)$. At each $p\in S$ choose a window $W_p$ about
$p$ inside some $U_p\in\mathcal U$. Choose a full row $y_p\in D$
extending $p$. Write $V_p\subseteq D$ for the open set of full rows
passing the tests of $W_p$.

*Reduction to shorter lengths.* For any $T\subseteq S$ the sets $V_p$
with $p\in T$ cover $\{y_q:q\in T\}$. By hereditary Lindelöfness
of $D$, countably many suffice. If $y_q$ belongs to one of the selected
$V_p$ and $\ell(q)\ge\ell(p)$, then $q$ reaches every position tested
by $W_p$ and passes the tests. Thus the corresponding $U_p$ cover $T$
apart from points shorter than some selected $p$.

*Induction on length.* Put $S_a=\{q\in S:\ell(q)<a\}$. Assume every
$S_b$ with $b<a$ is covered by countably many members of $\mathcal U$.
Apply the reduction to $T=S_a$. For each selected $p$, add a countable
cover of $S_{\ell(p)}$ from $\mathcal U$. The resulting countable
family covers $S_a$. By induction this works for every $a\in L$.
The same reduction with $T=S$ now gives a countable subcover of $S$. $\blacksquare$
