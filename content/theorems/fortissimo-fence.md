---
name: A fan of fences with a Fortissimo space of endpoints
kind: general
concerns: {properties: [strategically-rothberger, paracompact, contractible]}
status: lean
lean: TopologyByExample.FortissimoFence.op
---
## Statement

Let $A$ be any set and put $I=A\cup\{p\}$, with $p$ a new point.
Use the vertices and edges of an infinite path
$$D=\{[m,n]:m,n\in\mathbb N,\quad m\le n\le m+1\},$$
ordered by inclusion. Write $L(d),R(d)$ for the ends of $d\in D$ and
$z=[0,0]$. Add an endpoint $\infty$ to each arm, obtaining
$X=I\times(D\cup\{\infty\})$.

The following conditions on $U\subseteq X$ define the open sets of a topology.

* If $U$ contains any $(i,z)$, it contains every $(j,z)$.
* If $(i,d)\in U$ and $d\subseteq e$ in $D$, then $(i,e)\in U$.
* If $(p,d)\in U$ for $d\in D$, then $(i,d)\in U$ for all but finitely many $i$.
* If $(i,\infty)\in U$, then $(i,d)\in U$ for all sufficiently large $R(d)$.
* If $(p,\infty)\in U$, then $(i,\infty)\in U$ for all but countably many $i$.

This space $X$ is the *fan of fences with Fortissimo endpoints*, or in
short the fan of fences, with set of labels $I$. For $i\in I$
the set $\{i\}\times(D\cup\{\infty\})$ is the $i$-*arm*, the points $(i,z)$
are the *initial vertices*, and $(i,\infty)$ is the *endpoint* of its arm.

## Proof

The empty set and the whole space satisfy all five conditions.
For a union, a single member containing the point in question
gives each condition there. For the intersection of two open sets,
take the larger of the two tail bounds and the union of the two
exceptional sets at each level. $\blacksquare$
