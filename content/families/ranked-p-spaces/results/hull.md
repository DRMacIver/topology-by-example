---
name: 'Closure under rules on countable sets'
order: 2
status: lean
lean: TopologyByExample.RankedP.closed_hull
---
## Statement

Let $I$ be a set. Suppose a rule $f$ assigns a subset of $I$
of size at most $\mathfrak c$ to every countable $K\subseteq I$.
There is $M\subseteq I$ of size at most $\mathfrak c$ with
$f(K)\subseteq M$ for every countable $K\subseteq M$.

## Proof

Work in $\omega_1$ stages. At each stage let $S$ be the union
of the earlier sets, and keep $S$ together with $f(K)$ for
all countable $K\subseteq S$. Whenever $|S|\le\mathfrak c$
there are at most $\mathfrak c^{\aleph_0}=\mathfrak c$
such $K$. Hence the cardinal bound persists at each stage
and in the final union $M$. Every countable subset of $M$
is present before some countable stage, so the rule applies
to it there. $\blacksquare$
