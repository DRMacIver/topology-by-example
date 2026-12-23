---
name: Maximal codense ideal
aliases: [refinement by ideals]
topics: [basics, connectedness]
summary: A maximal ideal among those whose members contain no nonempty open set, and the finer topology in which its members are removed from open sets.
---
## Definition

An *ideal* on a set $X$ is a nonempty family of subsets of $X$ that is closed under subsets and finite unions. An ideal on a space $X$ is *codense* if none of its members contains a nonempty open subset of $X$. A **maximal codense ideal** is a codense ideal that is not properly contained in another codense ideal. Equivalently, it is a codense ideal $\mathcal M$ such that for every $S\subseteq X$ with $S\notin\mathcal M$ there are $E\in\mathcal M$ and a nonempty open set $U$ with $U\subseteq E\cup S$. The subsets of the sets $E\cup S$ with $E\in\mathcal M$ form the smallest ideal that contains $\mathcal M$ and $S$, and the second condition says that this ideal is not codense.

Let $\mathcal M$ be a maximal codense ideal on $X$ and let $T\in\mathcal M$ be closed in $X$. For every $x\in X$ let $\mathcal J_x\subseteq\mathcal M$ be an ideal, and let $\mathcal J_x=\mathcal M$ for all $x\notin T$. The *refinement* of $X$ by the ideals $\mathcal J_x$ is the set $X$ with the following topology. A set $W$ is open if for every $x\in W$ there are an open subset $U$ of $X$ with $x\in U$ and a set $E\in\mathcal J_x$ such that $U\setminus E\subseteq W$. These sets form a topology. For if $U\setminus E\subseteq W$ and $U'\setminus E'\subseteq W'$ with $E,E'\in\mathcal J_x$, then $(U\cap U')\setminus(E\cup E')\subseteq W\cap W'$ and $E\cup E'\in\mathcal J_x$. We call $T$ the *exceptional set*. In the simplest case $T$ is empty and $\mathcal J_x=\mathcal M$ for all $x$. This is the *refinement by $\mathcal M$*.

## Basic properties

Let $Y$ be the refinement of $X$ by the ideals $\mathcal J_x$ with the exceptional set $T$.

1. The topology of $Y$ is finer than the topology of $X$.
2. Let $E\subseteq X$, and suppose that $E\in\mathcal J_x$ for all $x\notin E$. Then $E$ is closed in $Y$, because $X\setminus E$ contains the set $U\setminus E$ with $U=X$.
3. Suppose that $E\in\mathcal J_x$ for all $x\in X$. By (2) all subsets of $E$ are closed in $Y$. So $E$ is closed and discrete in $Y$.
4. If $U$ is open in $X$ and disjoint from $T$, and if $E\in\mathcal M$, then $U\setminus E$ is open in $Y$. For $E\in\mathcal M$ the set $E\cup T$ is closed in $Y$, by the case $U=X\setminus T$.
5. Every neighbourhood of $x$ in $Y$ contains a set $U\setminus E$ with $U$ open in $X$, $x\in U$ and $E\in\mathcal M$. If $F\in\mathcal M$, then $E\cup F\in\mathcal M$, and so $U\setminus(E\cup F)$ is not empty.

Maximal codense ideals [exist and contain all nowhere dense sets](../theorems/maximal-codense-ideals.md). The refinement [inherits connectedness and the continuous real functions](../theorems/maximal-codense-refinement-properties.md) of $X$, but it can have [far fewer connected subsets](../theorems/maximal-codense-refinement-connected-subsets.md).
