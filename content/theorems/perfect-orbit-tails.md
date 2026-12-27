---
name: 'Deleting finitely many terms from a dense orbit'
kind: general
concerns: {properties: [t1]}
status: lean
lean: TopologyByExample.omegaLimit_eq_of_perfect_closure
---
## Statement

Let $a$ be a point of a set $A$, let $X$ be a $T_1$ space and let
$f_n:A\to X$ for $n\ge0$. If the closure $K$ of $\{f_n(a):n\ge0\}$
has no isolated points then the omega limit
$$
\bigcap_{m\ge0}\overline{\{f_n(a):n\ge m\}}
$$
is $K$.

## Proof

Every nonempty relatively open subset of $K$ is infinite. Indeed if
it were finite we could remove all but one point and still have
a relatively open set, since singletons are closed. Removing the values
of a finite initial segment therefore leaves a nonempty relatively
open set in which some term of the sequence must lie by density.
This term belongs to the tail. Every tail is thus dense in $K$. $\blacksquare$
