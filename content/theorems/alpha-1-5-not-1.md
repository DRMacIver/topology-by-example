---
name: 'Disjoint witnesses for $\alpha_{1.5}$ without $\alpha_1$'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1]
status: lean
lean: TopologyByExample.Alpha.half_not_one
---
## Statement

Suppose $X$ has [$\alpha_{1.5}$](../properties/alpha-1-5.md) and fails
[$\alpha_1$](../properties/alpha-1.md). At some $x$ there are pairwise
disjoint countably infinite sets $S_n$ converging to $x$ such that
every set converging to $x$ misses infinitely many points of each of
infinitely many $S_n$. Yet one converging set contains almost all of
each of infinitely many $S_n$.

## Proof

Take a family $R_n$ witnessing failure of $\alpha_1$ at $x$. Put
$D_n=R_n\setminus\bigcup_{i<n}R_i$. A set containing almost all of
each $D_i$ contains almost all of every $R_n$, since
$R_n\subseteq\bigcup_{i\le n}D_i$. Thus no set converging to $x$ can
contain almost all of every $D_i$. Indeed, intersecting such a set
with $\bigcup_n R_n$ would give a countably infinite witness.

There must be infinitely many infinite $D_i$, since otherwise their
finite union would converge and suffice. Enumerate just these infinite
sets as $S_n$. If a converging set missed infinitely many points of
only finitely many $S_n$, adjoining those whole sets would give the
forbidden witness. Finally the $S_n$ are disjoint, so $\alpha_{1.5}$
gives the last assertion. $\blacksquare$
