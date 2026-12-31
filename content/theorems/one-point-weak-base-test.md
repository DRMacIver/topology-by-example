---
name: 'A weak base at infinity via closed subsets of increasing sets'
kind: general
concerns:
  properties: [weakly-first-countable, compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.weak_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [weakly first countable](../properties/weakly-first-countable.md)
if and only if $X$ is weakly first countable and there are increasing
sets $E_n\subseteq X$ for $n\in\mathbb N$ such that a closed subset of
$X$ is [compact](../properties/compact.md) exactly when it is contained
in some $E_n$.

## Proof

Suppose $X^*$ has a decreasing weak base $B_n(z)$ at each point.
Restriction to the open subspace $X$ gives a weak base there.
Put $E_n=X^*\setminus B_n(\infty)$. If $F$ is closed and compact
in $X$, then $X^*\setminus F$ is open and contains some $B_n(\infty)$,
so $F\subseteq E_n$.

Conversely, if $F$ is closed in $X$ and $F\subseteq E_n$, then
$X^*\setminus F$ contains $B_n(\infty)$. At each ordinary point of
$X^*\setminus F$ it contains a weak basic set because $X\setminus F$
is open in $X^*$. Thus $X^*\setminus F$ is open and $F$ is compact.

Now suppose $X$ has a decreasing weak base at each point and sets
$E_n$ as above. Keep those basic sets at the ordinary points and use
$X^*\setminus E_n$ at $\infty$. The weak base test on $U\subseteq X^*$
at ordinary points says that $U\cap X$ is open in $X$. If $\infty\in U$,
the additional test says that $X^*\setminus U$ lies in some $E_n$,
equivalently that this closed subset of $X$ is compact. These are
precisely the conditions for $U$ to be open. $\blacksquare$
