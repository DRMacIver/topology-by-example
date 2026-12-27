---
name: 'Bounding a cover by collecting tests in stages'
order: 8
status: lean
lean: TopologyByExample.RankedP.coverBound_of_stages
---
## Statement

Let $\mathcal F$ be a family of subsets of a set $I$, closed under
taking subsets. Give it the topology of agreement on countable
sets. Suppose $\kappa\ge\mathfrak c$ and $R$ is a well-ordered set
of size at most $\kappa$ with every proper initial segment of size
at most $\mathfrak c$. Assume that for every $S\in\mathcal F$
each map $S\to R$ has a strict upper bound in $R$. Then every open
cover of $\mathcal F$ has a subcover of size at most $\kappa$.

## Proof

Fix an open cover. At stage $r\in R$ let $B$ be the union of the
coordinates collected earlier. Consider all pairs of countable
sets $P,N\subseteq B$. If possible choose a countable
$J\subseteq I\setminus B$ and a cover member containing every
point which includes $P$ and misses $N\cup J$. Record this member
and collect the coordinates in $J$.

By induction $|B|\le\mathfrak c$ since there are at most
$\mathfrak c$ earlier stages, and at each stage the number of
pairs is at most $\mathfrak c^{\aleph_0}=\mathfrak c$. Thus we
record at most $\kappa$ members in total.

Write $M$ for all coordinates collected. Given $x\in\mathcal F$,
put $y=x\cap M$. The first stages collecting the coordinates of
$y$ have a strict upper bound $r$. Thus $y\subseteq B$ at stage
$r$. Choose a countable test $K$ at $y$ refining the cover.
At this stage take
$$
P=K\cap y,\qquad N=(K\cap B)\setminus y.
$$
The choice $J=K\setminus B$ would work, so a member was recorded.
Its actual choice of extra coordinates lies in $M\setminus B$,
disjoint from $x$. As $x$ includes $P$ and misses $N$, the
recorded member contains $x$. $\blacksquare$
