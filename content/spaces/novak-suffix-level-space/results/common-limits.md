---
name: Common limits of two sequences of ultrafilters
status: lean
lean: TopologyByExample.NovakSuffixLevels.Marks.exists_limits
order: 10
---
## Statement

Let $x=(x_n)$ and $y=(y_n)$ be sequences in $\beta\mathbb N$, and let a [system of marks](../index.md) be given. There are points $a,b\in\beta\mathbb N$ such that for all open sets $V\ni a$ and $V'\ni b$ there are infinitely many $n$ with $x_n\in V$, $y_n\in V'$, with $x_n=a$ if $a$ is a mark, and with $y_n=b$ if $b$ is a mark.

## Proof

*Step 1: thin subsequences.* Call a sequence $(z_n)$ in $\beta\mathbb N$ *thin* if it is constant or if there are pairwise disjoint sets $A_n\subseteq\mathbb N$ with $A_n\in z_n$. Every sequence has a thin subsequence. If some value occurs infinitely often, there is a constant subsequence. Otherwise the set $F$ of values is infinite. By repeatedly dividing a set $S$ of natural numbers for which $F\cap\widehat S$ is infinite into two parts, [as in the first step here](../../novak-space/results/selection.md), we find pairwise disjoint sets $C_0,C_1,\dots$, each of which belongs to an element of $F$. For each $C_i$ choose an index $n_i$ with $C_i\in z_{n_i}$. The indices $n_i$ are distinct, because disjoint sets do not belong to the same ultrafilter. So we can pass to a subsequence of $(C_i)$ on which the $n_i$ increase, and this gives the claim.

A subsequence of a thin sequence is thin. So we may replace $x$ and $y$ by subsequences with the same indices and assume that both are thin.

*Step 2: limits along an ultrafilter.* For a free ultrafilter $q$ on $\mathbb N$ let
$$
a_q=\{S\subseteq\mathbb N:\{n:S\in x_n\}\in q\},\qquad b_q=\{S\subseteq\mathbb N:\{n:S\in y_n\}\in q\}.
$$
These are ultrafilters. If $V$ is an open neighbourhood of $a_q$, then $\{n:x_n\in V\}\in q$, and similarly for $b_q$.

If $x$ is constant, then $x_n=a_q$ for all $n$ and $q$. If not, let $A_n\in x_n$ be pairwise disjoint. Then the map $q\mapsto a_q$ is injective: let $q\ne r$ and choose $T\in q$ with $T\notin r$. Put $W=\bigcup_{n\in T}A_n$. For $n\in T$ we have $W\in x_n$. For $n\notin T$ the sets $W$ and $A_n$ are disjoint, so $W\notin x_n$. Thus $\{n:W\in x_n\}=T$, and $W\in a_q\setminus a_r$. There are at most $\mathfrak c$ marks, so there are at most $\mathfrak c$ free ultrafilters $q$ for which $a_q$ is a mark.

The same holds for $y$. As there are $2^{\mathfrak c}$ free ultrafilters, we can choose $q$ such that $a_q$ is not a mark or $x$ is constant with value $a_q$, and $b_q$ is not a mark or $y$ is constant with value $b_q$. Put $a=a_q$ and $b=b_q$. For open sets $V\ni a$ and $V'\ni b$ the set $\{n:x_n\in V,\ y_n\in V'\}$ belongs to $q$, so it is infinite. If $a$ is a mark, then $x$ is constant with value $a$, so $x_n=a$ for all these $n$. In the same way $y_n=b$ if $b$ is a mark. $\blacksquare$
