---
value: false
status: lean
lean: TopologyByExample.IteratedBing.isMeagre_univ
lean_proof: "not_not_intro TopologyByExample.IteratedBing.isMeagre_univ"
---
Let $L_n=X_0\cup\dots\cup X_n$. The complement of $L_n$ is open, since the neighbourhood condition at a point of $X_m$ concerns only points of $X_{m+1}$. So $L_n$ is closed.

The interior of $L_n$ is empty. Indeed, let $U$ be a nonempty open set and $x\in U\cap X_m$. There is a finite set $D\subseteq Q_m$ such that $U$ contains all points of $X_{m+1}$ agreeing with $x$ on $D$, and the set of all $(k,A)\in D$ with $x\in A$ is such a point. So $U$ meets $X_{m+1}$. Repeating this, $U$ meets $X_k$ for every $k\geq m$, and $U\not\subseteq L_n$.

Hence each $L_n$ is nowhere dense, and $X=\bigcup_n L_n$ is meagre in itself. $\blacksquare$
