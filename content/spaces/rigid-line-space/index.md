---
name: Rigid space of countable lines
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: inferInstance}
lean:
  type: TopologyByExample.RigidLineSpace.Space
  module: TopologyByExample.Spaces.RigidLineSpace
forms:
  subject: the rigid space of countable lines
---
## Definition

Let $Y_0=\mathbb N$, let $Y_{n+1}$ be the power set of $Y_n$, and let $X$ be the disjoint union of the sets $Y_n$,
called the *levels* of $X$. We have $|Y_n|<|Y_{n+1}|\le|X|$ for every $n$, and $|X|\ge2^{\aleph_0}$.

**Lines.** There is a family $\mathcal L$ of countable subsets of $X$, called *lines*, such that

1. distinct lines have finite intersection,
2. every line has finitely many points in each level, and
3. for every $R\subseteq X$ with $|R|=|X|$ and every $a\in X$ there are lines $L$ and $M$ with $L\cap M=\{a\}$ such that
   $L\cap R$ and $M\cap R$ are infinite.

A set $C\subseteq X$ is closed if $C=X$, or if the following two conditions hold.

- Every line that meets $C$ in an infinite set is contained in $C$.
- Every infinite subset of $C$ meets some line in an infinite set.

The sets satisfying these two conditions are called *thin*. Finite sets are thin, and a union of two thin sets is thin.
An intersection of closed sets, not all equal to $X$, is thin. So these are the closed sets of a topology. By (1), every
line is thin, and hence closed.

*Thin sets are countable.* Let $C$ be thin. If $C$ had infinitely many points in some level, then a line would contain
infinitely many of them, contrary to (2). So $C$ has finitely many points in each level.

**Construction of the lines.** First let $R\subseteq X$ with $|R|=|X|$. We find countable infinite sets $g(S)\subseteq
R$, one for each $S\subseteq X$, such that $g(S)\cap g(S')$ is finite for $S\ne S'$ and each $g(S)$ has at most one
point in each level. For given $n$ and $k$ there is $m\ge k$ with $|R\cap Y_m|\ge|Y_n|$. Otherwise, with
$N=\max(n,k)$, every level contains at most $|Y_N|$ points of $R$, and $|R|\le|Y_N|<|X|$. So there are
$m_0<m_1<\cdots$ with $|R\cap Y_{m_n}|\ge|Y_n|$. Since $S\cap Y_i$ is an element of $Y_{i+1}$, there are at most
$|Y_n|$ sequences of the form $(S\cap Y_0,\ldots,S\cap Y_{n-1})$ with $S\subseteq X$. Assign distinct points of $R\cap
Y_{m_n}$ to distinct such sequences, and let $g(S)$ consist of the points assigned to $(S\cap Y_i)_{i<n}$ for
$n\in\mathbb N$. If $S\ne S'$, then these sequences differ for all large $n$, so $g(S)\cap g(S')$ is finite.

Let $\mu=2^{|X|}$. There are at most $\mu$ pairs $(R,a)$ with $R\subseteq X$, $|R|=|X|$ and $a\in X$. List them, with
repetitions if necessary, in a sequence of length $\mu$. At each step fewer than $\mu$ lines have been constructed.
Let $(R,a)$ be the current pair, and let $g$ be as above. If $K$ is one of the earlier lines, then the sets $K\cap
g(S)$ that are infinite are distinct for distinct $S$, so there are at most $2^{\aleph_0}\le|X|<\mu$ such $S$. Hence
for fewer than $\mu$ sets $S$ does $g(S)$ meet some earlier line in an infinite set. Choose another $S$ and add the
line $g(S)\cup\{a\}$.

Conditions (1) and (2) are clear. For (3), let $L$ be the line constructed for $(R,a)$. It is countable, so
$|R\setminus L|=|X|$. Let $M$ be the line constructed for $(R\setminus L,a)$. Then
$M\subseteq(R\setminus L)\cup\{a\}$, so $L\cap M=\{a\}$, and both lines meet $R$ in infinite sets.

## Description

The space is [Noetherian](noetherian.md), [T₁](t1.md), [hyperconnected](hyperconnected.md),
[sequential](sequential.md) and [strongly Choquet](strongly-choquet.md). It is [uncountable](countable.md), and every
proper closed subset is countable. Every retraction of the space is constant or the identity, so
[all retracts are closed](closed-retracts.md).
