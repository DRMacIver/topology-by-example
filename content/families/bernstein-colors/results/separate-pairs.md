---
name: 'Separating pairs in closed relations'
order: 14
status: lean
lean: TopologyByExample.CDHBernstein.splitting
---
## Statement

Let $V$ be a nonempty Polish space without isolated points.
For $R\subseteq V^2$, let $P(R)$ consist of the pairs $(x,y)\in R$
such that $(x,y)$ is the only pair in $R$ with first coordinate $x$
and the only pair in $R$ with second coordinate $y$.
Say a relation $T$ is *ample* if for every $A\subseteq V$ of size
less than $\mathfrak c$ there is $(x,y)\in T$ with $x\ne y$ and
$x,y\notin A$.

There is a Bernstein set $X\subseteq V$ such that whenever $R$ is closed
and $P(R)$ is ample, some $(x,y)\in P(R)$ has $x\in X$ and $y\notin X$.

## Proof

We choose one pair per closed relation, using no coordinate twice.

*Choice of pairs.* There are at most $\mathfrak c$ closed relations
by second countability of $V^2$. List them in order type at most the
initial ordinal of $\mathfrak c$. At each stage fewer than $\mathfrak c$
points have been used. For the current relation $R$, choose a pair of
distinct unused points in $P(R)$ if that set is ample, in $R$ if
only $R$ is ample, and in $V^2$ otherwise. The last choice is possible
because $V$ contains a [Cantor set](../../../theorems/perfect-complete-metric-cantor-injection.md).

*The partition.* Let $X$ consist of the first coordinates. All second
coordinates lie outside $X$, which gives the assertion about $P(R)$.
If $F$ is closed and uncountable, it contains a [Cantor square](two-cantor.md).
Thus $F\times F$ is ample. The pair chosen for this closed relation
lies in $F\times F$, so both colours meet $F$. $\blacksquare$
