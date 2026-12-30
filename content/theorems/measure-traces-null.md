---
name: 'Null sets and category in a clopen refinement'
kind: general
concerns:
  properties: [baire, countable-sets-closed, nodec]
status: lean
lean: TopologyByExample.BooleanSierpinski.null_ideal
references:
  - {source: tall-1976-density-topology, locator: "Theorem 2.7, p. 276", note: "the corresponding equivalences for the density topology"}
---
## Statement

In the [measure refinement](measure-traces-closures.md) $X$ of a set
of finite outer measure, a subset $D$ is meagre if and only if
$\lambda^*(D)=0$. These sets are all closed, discrete and nowhere
dense. In particular $X$ is [Baire](../properties/baire.md),
[every countable set is closed](../properties/countable-sets-closed.md)
and $X$ is [nodec](../properties/nodec.md).

## Proof

First let $D$ be null and $x\in X\setminus D$. Put $r_n=1/(n+1)$
and choose positive $\varepsilon_n$ summing to less than one.
Take ordinary open $V_n\supseteq D$ of measure less than
$\varepsilon_n r_n^2$ and form
$$
V=\bigcup_n\bigl(V_n\setminus[x-r_n,x+r_n]\bigr).
$$
This ordinary open set covers $D$. Only terms with $r_n<r$ contribute
inside $[x-r,x+r]$, giving measure at most $r^2$. Thus $V$ has
density zero at $x$. The trace of $V^c$ contains $x$ and misses $D$,
since every point of $D$ accepts $V$. Hence $D$ and all its subsets
are closed.

Every nonempty basic open set $U^*$ has positive outer measure.
Indeed $P\cap U$ is accepted by some point, so it has positive
measure. Almost every point of $S\cap U$ belongs to $U^*$ and
$\lambda^*(S\cap U)=\lambda(P\cap U)$. Consequently a null set
is nowhere dense.

Conversely suppose $\lambda^*(D)>0$ and take a measurable hull
$H$ of $D$. The trace $H^*$ meets $D$ since almost every point of
$H$ accepts $H$. Whenever a basic neighbourhood $V^*$ meets $H^*$,
the set $H\cap V$ has positive measure. Then
$\lambda^*(D\cap V)=\lambda(H\cap V)>0$, so some point of $D\cap V$
accepts $V$. Thus $H^*\subseteq\overline D$, proving that $D$
cannot be nowhere dense.

Countable unions of null sets are null, so the meagre and nowhere
dense sets coincide. A nonempty open set has positive outer measure
and therefore cannot be meagre. $\blacksquare$
