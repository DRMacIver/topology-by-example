---
name: Open families are completely Ramsey
status: lean
lean: TopologyByExample.Ellentuck.completelyRamsey_of_isOpen
order: 1
references:
  - {source: ellentuck-1974-analytic-ramsey, locator: 'pp. 163–165'}
---
## Statement

Every open family in the [Ellentuck topology](../index.md) is completely Ramsey.

For a finite stem $s$ and an infinite reservoir $A$ put
$$
I(s,A)=[s,s\cup A].
$$
A family $\mathcal F$ is *completely Ramsey* if for every $s,A$ there
is an infinite $B\subseteq A$ such that $I(s,B)$ lies in $\mathcal F$
or misses $\mathcal F$. One can always discard the finitely many points
of $A$ at or below a member of $s$, so the same condition results if
the stem must be an initial segment.

## Proof

Fix an open family $U$. Say that $(s,A)$ is *rejected* if no infinite
$B\subseteq A$ has $I(s,B)\subseteq U$. Rejection persists when the
reservoir is thinned. It suffices to find an infinite $B\subseteq A$ with
$I(s,B)$ disjoint from $U$ whenever $(s,A)$ is rejected.

*One more point.* For a rejected $(s,A)$ there is an infinite
$C\subseteq A$ such that $(s\cup\{i\},C)$ is rejected for every $i\in C$.
Otherwise, inside any infinite subset of $A$ one could choose a point $i$
and an infinite further subset $D$ with $I(s\cup\{i\},D)\subseteq U$.
Start above the stem and repeat inside $D$ above $i$. This produces
an increasing sequence of points with range $R$. Any member of $I(s,R)$
contains a first chosen point $i$ outside $s$. All its further points
outside $s$ belong to the corresponding $D$. Thus $I(s,R)\subseteq U$,
contradicting rejection.

*All finite extensions.* Begin with the rejected stem $s$ and a reservoir
above it. Keep a finite set $F$ of chosen points and a common infinite
reservoir $C$ above them such that $(s\cup t,C)$ is rejected for every
$t\subseteq F$. Initially $F$ is empty. Apply the preceding step in turn
to these finitely many stems, shrinking the common reservoir each time.
Choose a new point from the result and keep the tail above it. Rejection
now holds for every subset of the enlarged $F$.

Let $B$ be the infinite set of chosen points. Suppose $X\in I(s,B)\cap U$.
Openness gives a finite $r\subseteq X$ with $[r,X]\subseteq U$.
At some stage $r\subseteq s\cup F$. Put $t=X\cap F$. The infinite
set $X\setminus(s\cup t)$ lies in the reservoir at that stage, and
$$
I(s\cup t,X\setminus(s\cup t))\subseteq [r,X]\subseteq U.
$$
This contradicts rejection and proves the assertion. $\blacksquare$
