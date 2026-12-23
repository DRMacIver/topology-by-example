---
value: true
status: lean
lean: instance
---
Let a sequence $q_0,q_1,\dots$ in $X$ converge to $q=\{c,\sigma(c)\}$. Let $E$ be the union of all $q_n$ with $q_n\ne q$. If $U\subseteq Z$ is open with $q\subseteq U$, then $q_n\subseteq U$ for almost all $n$. So $E\setminus U$ is finite.

Suppose that $E$ is infinite, and let $e$ be an injective sequence in $E$. By the theorem on [limits outside small sets](results/limits.md) there is a free ultrafilter $u$ such that $e$ has a limit $z\notin q$ along $u$. Let $A$ be a closed neighbourhood of $z$ that is disjoint from $q$. Then $E\cap A$ is finite, since $Z\setminus A$ is an open set that contains $q$. So $e_n\in A$ for only finitely many $n$, although the set of these $n$ is in $u$, a contradiction.

Hence $E$ is finite, and $Z\setminus E$ is open. It contains $q$, since $q$ is disjoint from the other points of $X$. So $q_n\subseteq Z\setminus E$ for almost all $n$, and for these $n$ we have $q_n=q$. $\blacksquare$
