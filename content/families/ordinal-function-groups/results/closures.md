---
name: 'Closures along the first uncountable ordinal'
order: 6
status: lean
lean: TopologyByExample.OrdinalFunction.first_closure
when: [uncountable-domain]
---
## Statement

Suppose $\alpha>0$. Let $I$ consist of the $i<\kappa$ for which
$[0,i]$ is countable. Then $I$ is uncountable. Fix a nonzero $y$
and use the [initial-segment indicators](indicators.md) $p_i$ for
$i\in I$. If an open set contains uncountably many of these points,
its closure contains all but countably many of them.

## Proof

Exactly the ordinals below $\omega_1$ belong to $I$. At each
$x\in K$ the values $p_i(x)$ for $i\in I$ are constant except at
countably many indices. They are always zero if $x\notin I$ and
equal $y$ for $i\ge x$ if $x\in I$.

Let $U$ be open and contain uncountably many $p_i$. For each of
these choose a finite $F_i\subseteq K$ such that agreement with
$p_i$ on $F_i$ forces membership in $U$. By the
[$\Delta$-system lemma](../../../theorems/finite-delta-system.md)
uncountably many $F_i$ have a common root $R$ and pairwise disjoint
remainders. Discard the countably many exceptions to the common
values on $R$.

Take any $j\in I$ with the common values on $R$. For any basic
neighbourhood of $p_j$, with finite set of coordinates $D$, some
retained $F_i$ has $(F_i\setminus R)\cap D=\varnothing$.
[Interpolation](interpolation.md) gives a function agreeing with
$p_i$ on $F_i$ and with $p_j$ on $D$. Thus $p_j\in\overline U$.
Only countably many indices fail the tests on $R$. $\blacksquare$
