---
name: Closures of neighbourhoods of the apex
status: lean
lean: TopologyByExample.CoherentSheet.exists_isOpen_subset_closure
order: 3
---
## Statement

Let $U$ be a neighbourhood of $\infty$. Then there is an open set $W\subseteq\overline U$ with $\infty\notin W$ that contains a point $e_\alpha$.

## Proof

The set $U$ contains a set $V(S)$. By the [bound for $S$](sets-in-the-sheet.md) there is a countable ordinal $\beta$ such that $(\xi,n)\in U$ for all $\xi\ge\beta$ and all $n$.

We show that $e_\xi\in\overline U$ for every $\xi>\beta$. Let $N(\gamma,\xi,F)$ be a basic neighbourhood of $e_\xi$. If $\gamma<\beta$, then we may replace $\gamma$ by $\beta$ and $F$ by $F\cup(A_\gamma\setminus A_\beta)$, which gives a smaller neighbourhood. So we may assume that $\gamma\ge\beta$. The points $(\gamma,n)$ with $n\ge h_\xi(\gamma)$ lie in $A_\xi\setminus A_\gamma$ and in $U$, and only finitely many of them lie in $F$.

Let $\alpha>\beta$, and let
$$W=\{e_\xi:\beta<\xi\le\alpha\}\cup\bigl((A_\alpha\setminus A_\beta)\cap U\bigr).$$
Then $W\subseteq\overline U$. Let $\beta<\xi\le\alpha$, and let $F=(A_\xi\setminus A_\beta)\setminus W$. A point $(\zeta,n)\in F$ belongs to $A_\xi\setminus A_\alpha$, or it is not in $U$. In the second case $\zeta<\beta$, and $(\zeta,n)\notin A_\beta$, so $(\zeta,n)\in A_\xi\cap B_\beta$. Both sets $A_\xi\setminus A_\alpha$ and $A_\xi\cap B_\beta$ are [finite](sets-in-the-sheet.md), and so $F$ is finite. As $N(\beta,\xi,F)\subseteq W$, the set $W$ is open. $\blacksquare$
