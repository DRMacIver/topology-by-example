---
name: Every subset is a countable intersection of open sets
order: 1
status: lean
lean: TopologyByExample.IteratedBing.isGδ_set
---
## Statement

Every subset of the [iterated Bing space](../index.md) is a $G_\delta$ set.

## Proof

Given $A\subseteq X$, put
$$
U_k=A\cup\bigcup_{n\ge 0}\{y\in X_{n+1}:(k,X_n)\in y\}.
$$
Each $U_k$ is open, since at $x\in U_k\cap X_n$ the single coordinate
$(k,X_n)$ forces every point of $X_{n+1}$ agreeing with $x$ to belong
to $U_k$. Outside $A$ a point of $X_0$ belongs to no $U_k$, and a
point of a higher level belongs to only finitely many $U_k$ since it
is a finite set. Hence $A=\bigcap_k U_k$. $\blacksquare$
