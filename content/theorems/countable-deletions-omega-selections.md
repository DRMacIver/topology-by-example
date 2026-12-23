---
name: Countable deletions and ω-covers
kind: general
concerns:
  properties: [omega-menger, omega-rothberger, second-countable, t1]
status: lean
lean: TopologyByExample.CountableDeletion.omega_selection
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) [second countable](../properties/second-countable.md) space. Let $X'$ be the same set with the topology whose basis
consists of the sets $V\setminus A$, where $V$ is open in $X$ and $A$ is countable. If $X$ is
[ω-Menger](../properties/omega-menger.md), then so is $X'$. If $X$ is [ω-Rothberger](../properties/omega-rothberger.md), then so is $X'$.

## Proof

For $U$ open in $X'$ there is an open $V(U)\supseteq U$ of $X$ such that $V(U)\setminus U$ is countable. Indeed, let $V(U)$ be the
union of all open $V$ of $X$ with $V\setminus U$ countable. By second countability countably many of these $V$ have the same union.
If $U\ne X$, remove from $V(U)$ one point outside $U$. The result is still open, since $X$ is $T_1$. So we may assume that $V(U)\ne X$ as well.

Let $\mathcal U_0,\mathcal U_1,\dots$ be $\omega$-covers of $X'$. For $n\in\mathbb N$ and a finite $A\subseteq X$ the sets $V(U)$ with
$A\subseteq U\in\mathcal U_n$ form an $\omega$-cover of $X$. By [second countability](second-countable-implies-omega-lindelof.md) there is a countable $\mathcal W(n,A)\subseteq\{U\in\mathcal U_n:A\subseteq U\}$ such
that the sets $V(U)$ with $U\in\mathcal W(n,A)$ still form an $\omega$-cover of $X$.

There is a countable set $E$ such that $V(U)\setminus U\subseteq E$ for all $n$, all finite $A\subseteq E$ and all $U\in\mathcal W(n,A)$. To obtain
it, start with $\varnothing$ and repeatedly add these countably many countable sets. The union of the resulting increasing sequence is $E$.

List the finite subsets of $E$ as $(A_i)_{i\in\mathbb N}$, with repetitions if necessary, and split $\mathbb N$ into infinite sets $M_i$. For each $i$ apply the
selection property of $X$ to the $\omega$-covers $\{V(U):U\in\mathcal W(n,A_i)\}$ with $n\in M_i$. This selects finitely many members, or one
member, of each $\mathcal W(n,A_i)$, such that every finite subset of $X$ lies in $V(U)$ for some $U$ selected for some $n\in M_i$.

These selections are as required. Let $S\subseteq X$ be finite, and let $S\cap E=A_i$. Choose a selected $U\in\mathcal W(n,A_i)$ with $n\in M_i$ and
$S\subseteq V(U)$. Then $S\cap E\subseteq U$, and $S\setminus E\subseteq V(U)\setminus E\subseteq U$. Hence $S\subseteq U$. $\blacksquare$
