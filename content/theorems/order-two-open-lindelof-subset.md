---
name: 'Open refinements of multiplicity two over a Lindelöf subset'
kind: general
concerns:
  properties: [dim-at-most-one, locally-relatively-compact, lindelof]
status: lean
lean: TopologyByExample.TailDimension.local_compact_charts
---
## Statement

Let $X$ be [locally relatively compact](../properties/locally-relatively-compact.md)
and of [dimension at most one](../properties/dim-at-most-one.md).
Let $Y$ be a nonempty [Lindelöf](../properties/lindelof.md) subspace of $X$.
Assign an open neighbourhood $W_x$ to each $x\in X$.

There are countably many open sets $V_i$ in $X$ covering $Y$, each
contained in some $W_x$, with no point of $X$ in more than two of
the $V_i$.

## Proof

Choose closed compact neighbourhoods of the points of $Y$.
Countably many of them, say $K_n$, have interiors covering $Y$.
Their union $Z$ is Lindelöf, so countably many of the $W_x$ cover $Z$.
Use these as an initial family $(U_i)$, repeating sets if necessary.

Keep the $U_i$ open and covering $Z$, with multiplicity at most two
on the union $O$ of the interiors already treated. At step $n$, choose
finitely many $U_i$ covering $K_n$. Add $X\setminus K_n$ to each of
these, shrink the resulting finite open cover to multiplicity at most
two and intersect each set with the corresponding $U_i$. This gives
open $P_i\subseteq U_i$ covering $K_n$, taking $P_i$ empty for
unselected indices. Replace each $U_i$ by
$$
P_i\cup\bigl(U_i\cap((X\setminus K_n)\cup O)\bigr).
$$
These sets still cover $Z$. Membership is unchanged on $O$, and on
$\operatorname{int} K_n\setminus O$ the new sets agree with the $P_i$.
We may therefore add $\operatorname{int} K_n$ to $O$.

For each index take the union of $O\cap U_i$ over all stages. These
open sets lie in the corresponding original members, since the $U_i$
only shrink. Their traces on each region $O$ agree with the family at
the stage when it was reached. They cover $Y$ and have multiplicity
at most two there and throughout $X$, since they are empty off
$\bigcup_n\operatorname{int}K_n$. $\blacksquare$
