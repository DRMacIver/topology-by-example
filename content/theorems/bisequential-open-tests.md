---
name: Missing countably many samples with an open compact cover
kind: general
concerns:
  properties: [k-menger]
status: lean
lean: TopologyByExample.Bisequential.open_tests
---
## Statement

Let $X$ be [$k$-Menger](../properties/k-menger.md) and let $q$ be an
[ultrafilter](../glossary/filter-and-ultrafilter.md) on $X$. For each
$A\in q$ choose a set $S_A\subseteq A$ contained in no compact set.
Let $\mathcal F\subseteq q$ be countable and closed under finite
intersections, including the empty intersection $X$. Put
$M=\bigcup_{A\in\mathcal F}S_A$.

There is a countable $k$-cover of $X$ each of whose members misses
at least one point of $A\cap M$ for every $A\in\mathcal F$.

## Proof

List $\mathcal F$ with repetitions if needed, and let $E_n$ be
the intersection through term $n$. In round $n$ take all open sets
missing a point of $S_{E_n}$. These form a $k$-cover. Otherwise some
compact $K$ has $S_{E_n}$ in the intersection of its open supersets.
This intersection is compact, since a finite union of open sets
covering $K$ covers the intersection too.

Make finite selections whose union is a $k$-cover. For each member
selected at step $n$ take one point of $S_{E_n}$ it misses. Let
$D_n$ be the finite set of points obtained at this step. No compact
set contains $\bigcup_n D_n$, since it would have to lie in a
selected open set.

Now take all open sets $U$ for which $D_n\not\subseteq U$ infinitely
often. These form a $k$-cover. Indeed, if some compact $K$ lay in
none of them, $K\cup\bigcup_n D_n$ would be compact. In any open
cover finitely many members would cover $K$, leaving only finitely
many finite sets to cover. By
[$k$-Lindelöfness](k-menger-implies-k-lindelof.md) take a countable
$k$-subcover. Each member misses points from arbitrarily late
$D_n$, and $D_n\subseteq A\cap M$ eventually for each
$A\in\mathcal F$. $\blacksquare$
