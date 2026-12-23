---
name: Choosing points from sets whose closures meet a compact set
kind: general
concerns:
  properties: [semiregular]
status: lean
lean: TopologyByExample.NetworkMultiplicity.compact_transversal
---
## Statement

Let $X$ be [semiregular](../properties/semiregular.md), $D$ dense in $X$
and $K\subseteq X$ compact. Suppose $I$ is infinite, $|I|\ge 2^{|D|}$,
and $K\cap\overline{A_i}\ne\varnothing$ for each $i\in I$.
One can choose $x_i\in A_i$ for each $i$ so that
$K\cap\overline{\{x_i:i\in I\}}\ne\varnothing$.

The closures may meet $K$ at different points. In particular, in a
separable semiregular space a family indexed by the continuum suffices.

## Proof

A regular open set $U$ is determined by its trace on $D$, since
$U=\operatorname{int}\overline{U\cap D}$. There are at most $2^{|D|}$
such sets. Since $I$ is infinite, we can assign a different index to
each finite cover of $K$ by regular open sets.

At each assigned index $i$ choose $x_i$ in $A_i$ and in the union of
its cover. This is possible because the union is open and contains
a point of $\overline{A_i}$. At the other indices choose arbitrarily
in $A_i$.

If the closure of the chosen points missed $K$, its complement would
be an open neighbourhood of $K$. Semiregularity and compactness
would give a finite cover of $K$ by regular open sets contained in
this complement. Its assigned point would then lie outside the closure
of all the chosen points, a contradiction. $\blacksquare$
