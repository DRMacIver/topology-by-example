---
name: A countable cover criterion for complete quasi-metrizability
kind: general
status: lean
lean: TopologyByExample.complete_of_covers
concerns:
  properties: [quasi-metrizable, completely-quasi-metrizable, second-countable, t0]
---
## Statement

Let $(B_j)$ be a countable base of a $T_0$ space. Fix countably many
subfamilies of this base. Suppose a sequence $(u_n)$ satisfying both
conditions below always admits a point $x$ belonging to precisely the
basic opens that eventually contain the sequence.

1. Membership in each $B_j$ is eventually constant.
2. For each chosen subfamily, if its union eventually contains the sequence,
   some single member eventually contains the sequence.

Then the space is [completely quasi-metrizable](../properties/completely-quasi-metrizable.md).

## Proof

Adjoin every singleton subfamily and enumerate the resulting families.
Let $r_i(x)$ be the least index $j$ of a basic open in family $i$ containing
$x$, or $\infty$ if there is none. Put
$$d(x,y)=\sup\bigl(\{0\}\cup\{1/(i+1):r_i(x)<r_i(y)\}\bigr).$$
A strict increase from $x$ to $z$ forces an increase on at least one leg
through $y$, giving the triangle inequality. Singleton families give
separation and ensure that forward balls refine the base. A ball requires
only finitely many inequalities $r_i(y)\le r_i(x)$, each defining an open set.

Along a forward Cauchy sequence every rank is eventually nonincreasing
and hence eventually constant. This gives both conditions. Take the point
$x$ in the hypothesis. Each finite limiting rank is the rank of $x$,
since membership agrees eventually for the finitely many basic opens
up to that index. An infinite limiting rank also agrees, since no member
of that family contains $x$. Agreement of any finite initial segment
of ranks eventually holds simultaneously, giving symmetric convergence. $\blacksquare$
