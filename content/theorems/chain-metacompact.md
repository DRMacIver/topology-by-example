---
name: Metacompact chains
kind: general
concerns:
  properties: [metacompact]
status: lean
lean: TopologyByExample.JonesChain.metacompactSpace
---
## Statement

Let $Z$ be a [metacompact](../properties/metacompact.md) space. Then every [chain](../glossary/chain-along-thick-family.md) $C_A(Z)$ is metacompact.

## Proof

Let $(z_{i,l})$ be the thick family of $Z$, and let $N$ be the open set of all points of $Z$ outside this family.

*A point-finite family in $Z$.* We show that there are open sets $V_{i,l}\ni z_{i,l}$ in $Z$ such that every point of $Z$ lies in only finitely many of them. The sets $N\cup\{z_{i,l}\}$ are open and cover $Z$. Let $\mathcal V$ be a point-finite open cover that refines this cover, and let $V_{i,l}\in\mathcal V$ contain $z_{i,l}$. Every member of $\mathcal V$ contains at most one point of the thick family. So the sets $V_{i,l}$ are different for different pairs, and every point lies in only finitely many of them.

*Neighbourhoods of glued points.* For $n\in\mathbb Z$ and $i\in I$ let $x_{n,i}=\kappa_n(z_{i,0})=\kappa_{n-1}(z_{i,1})$. Let $G_{n,i}$ consist of $x_{n,i}$ and the sets $\kappa_n(V_{i,0}\cap N)$ and $\kappa_{n-1}(V_{i,1}\cap N)$. This is a [neighbourhood](chain-neighbourhoods.md) of $x_{n,i}$. It contains no other glued point and no apex. A point in $\kappa_m(N)$ can lie in $G_{n,i}$ only for $n=m$ or $n=m+1$, and only for finitely many $i$. So every point lies in only finitely many of the sets $G_{n,i}$.

*A refinement.* Let $\mathcal U$ be an open cover of $C_A(Z)$, and for every point $x$ choose $U_x\in\mathcal U$ with $x\in U_x$. For every $n$ let $\mathcal V_n$ be a point-finite open cover of $Z$ that refines the cover by the sets $\kappa_n^{-1}(U)$ with $U\in\mathcal U$. Consider the sets

- $U_x$ for the apices $x$,
- $U_{x_{n,i}}\cap\operatorname{int}G_{n,i}$ for $n\in\mathbb Z$ and $i\in I$, and
- $\kappa_n(V\cap N)$ for $n\in\mathbb Z$ and $V\in\mathcal V_n$.

They are open and cover $C_A(Z)$, and each of them is contained in a member of $\mathcal U$. Every point lies in only finitely many of them, since a point in $\kappa_n(N)$ lies in no other copy. $\blacksquare$
