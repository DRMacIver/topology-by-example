---
value: true
status: lean
lean: TopologyByExample.BoundedPrefixes.countablyParacompact
---
Let $\mathcal U$ be a countable open cover. At each branch $x$
take the least length $n(x)$ for which a
[basic neighbourhood](index.md) $B(x,n(x),F)$ lies in some
$U\in\mathcal U$. This length is constant on $D(x,n(x))$.
Indeed the same neighbourhood works throughout the cylinder, and
a shorter one at any branch there would also work at $x$.
The chosen cylinders therefore partition the branches.

For each cylinder choose one such $F$ and $U$.
Number the members of $\mathcal U$ injectively by natural numbers
and let $c(x)$ be the number of the member chosen on the cylinder
of $x$. Adjoin $c$ to each chosen $F$. This gives smaller basic
neighbourhoods since $c$ is constant on each cylinder.

For each $U$ take the union of the resulting neighbourhoods
assigned to it. Distinct unions are disjoint on the branches
by the partition, and also on the second summand since $t(c)$
at a point $(b,t)$ must equal the number of $U$. Add the
uncovered isolated points as singletons. After discarding any
empty set this is a partition by open sets refining $\mathcal U$,
so each point has an open neighbourhood meeting only one member.
$\blacksquare$
