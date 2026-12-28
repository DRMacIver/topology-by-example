---
name: Closed discrete sets in regular star-compact spaces
kind: general
concerns:
  properties: [regular, star-compact, countable-extent, closed-discrete-continuum]
status: lean
lean: TopologyByExample.StarCover.StarCompact.strict_bound
---
## Statement

In a [regular](../properties/regular.md)
[star-compact](../properties/star-compact.md) space $X$,
every infinite closed discrete subset $D$ satisfies $|D|<|X|$.

## Proof

Suppose $|D|=|X|$. For each $x\in X$, the set $D\setminus\{x\}$
is closed. By regularity, choose an open neighbourhood $V_x$
of $x$ whose closure misses $D\setminus\{x\}$.

Assign distinct points $d(F,n)\in D$ to the pairs consisting
of a finite set $F\subseteq X$ and $n\in\mathbb N$. There are
only $|X|$ such pairs. For $d=d(F,n)$ put
$$
W_d=V_d\setminus\bigcup_{y\in F\setminus\{d\}}\overline{V_y}.
$$
This is an open neighbourhood of $d$. At all unassigned points
take $W_x=V_x$.

Choose a finite set $F$ of indices such that the star of
$\bigcup_{x\in F}W_x$ in this cover is all of $X$. Pick $n$
so that $d=d(F,n)$ lies outside $F$. The only member of the
cover containing $d$ is $W_d$, and it misses all the selected
members. This contradicts the choice of $F$. $\blacksquare$
