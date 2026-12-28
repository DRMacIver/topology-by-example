---
name: Size of closed discrete sets in strongly star-compact spaces
kind: general
concerns:
  properties: [strongly-star-compact, t1, countable-extent, closed-discrete-continuum]
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.strict_bound
---
## Statement

Let $X$ be [strongly star-compact](../properties/strongly-star-compact.md)
and $D\subseteq X$ infinite, closed and discrete. Suppose that
$d\in\overline{\{x\}}$ for $d\in D$ and $x\in X$ requires $d=x$.
Then $|D|<|X|$. In particular this holds when $X$ is
[$T_1$](../properties/t1.md).

## Proof

Suppose $|D|=|X|$. Assign distinct points $d(F,n)\in D$ to all
pairs consisting of a finite $F\subseteq X$ and an $n\in\mathbb N$.
This is possible since there are only $|X|$ such pairs.

For each pair choose an open neighbourhood $U(F,n)$ of $d(F,n)$
missing $F\setminus\{d(F,n)\}$. Indeed, we may remove the closures
of the singletons of these finitely many other points.
Some [finite set](point-star-neighbourhoods-of-closed-discrete-sets.md)
$A$ meets all the chosen neighbourhoods. To meet $U(A,n)$ it must
contain $d(A,n)$, for every $n$. This contradicts finiteness.
$\blacksquare$
