---
name: 'Dense open sets have clopen shrinkings of which any n meet'
kind: general
concerns:
  properties: [zero-dimensional, countable-pi-weight]
status: lean
lean: TopologyByExample.RigidTraces.simultaneous
---
## Statement

Suppose $X$ has a countable [π-base](../properties/countable-pi-weight.md)
of clopen sets. Fix a nonempty open $W$ and a natural number $n$.
For every family $(D_i)_{i\in I}$ of dense open sets one can choose
clopen sets $V_i\subseteq W\cap D_i$ such that any at most $n$ of
them have a common point in $W$. The index set can be arbitrarily
large.

## Proof

Use only finite unions of members of the π-base. Give these unions
distinct natural number codes. At $n=0$ take all the unions empty.

Suppose the choices have been made for $n$. For every $i$ consider
all intersections $H$ of $W$ with a finite family of unions whose
codes are at most that of $V_i$. Include the empty family, which
gives $H=W$. There are only finitely many such $H$. For each
nonempty $H$, enlarge $V_i$ by adding one basic clopen set inside
$H\cap D_i$. Make all these enlargements using the old codes.

Given between one and $n+1$ indices, choose one with largest old
code. The other old unions meet in $W$ by induction. The chosen
member was enlarged so as to meet exactly this intersection. The
common point survives all other enlargements. $\blacksquare$
