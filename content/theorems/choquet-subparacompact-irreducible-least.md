---
name: A least point in each irreducible closed set
kind: general
concerns:
  properties: [strongly-choquet, subparacompact]
status: lean
lean: TopologyByExample.StronglyChoquetSpace.exists_least_of_irreducible
---
## Statement

Suppose $X$ is [strongly Choquet](../properties/strongly-choquet.md)
and [subparacompact](../properties/subparacompact.md).
Every nonempty irreducible closed subset $D$ of $X$ has a point $p$
to which every point of $D$ specialises.

## Proof

In fact, every open cover of $X$ has a member containing $D$.
Take a sequence of refining open covers $\mathcal V_n$ witnessing
subparacompactness. The set $F_n$ of points covered just once by
$\mathcal V_n$ is closed, since its complement is a union of
intersections of distinct members. The $F_n$ cover $X$.

For some $n$, $F_n$ contains a nonempty relatively open part of $D$.
Otherwise play against a winning strategy for the second player,
at round $n$ marking a point of $D$ in the previous reply outside
$F_n$ and playing that reply minus $F_n$. This is possible because
each reply contains the marked point. A point in all the moves
would avoid every $F_n$.

Any two members of $\mathcal V_n$ meeting $D$ meet each other in
this relatively open part by irreducibility. They must therefore
coincide. The unique member meeting $D$ contains it, as does some
member of the original cover.

If the asserted point did not exist, the complements of
$\overline{\{x\}}$ for $x\in D$ would cover $X$, since $D$ is closed.
None contains $D$, a contradiction. $\blacksquare$
