---
name: Greatest limits of ultrafilters on tagged products
order: 2
status: lean
lean: TopologyByExample.QuasiTwins.greatest_limit
---
## Statement

In the [space of tagged products](../index.md), every
[ultrafilter](../../../glossary/filter-and-ultrafilter.md)
containing $\{x:t_x\le s\}$ for some $s<1$ has a greatest limit
in the [specialisation order](order.md).

## Proof

Write $\mathcal F$ for the ultrafilter. Take the ordinary limit $t$
of the parameters in $[0,s]$. For each $i$, let $T_i$ be the unique
letter set with $\{x:T_i(x)=T_i\}\in\mathcal F$.
This works because there are only finitely many
possible sets at $i$. It is nonempty, and
$|T_i|\le c_i(t)$ since for parameters $u$ sufficiently close to
$t$ we have $\lfloor(i+1)u\rfloor\le\lfloor(i+1)t\rfloor$.

Keep a tag $p$ exactly when $\{x:p\in R(x)\}\in\mathcal F$.
Every retained label fits each $T_i$, by intersecting the two
corresponding members. No two retained tags can have different
colours for the same reason. These choices give a point $z$.

Every basic neighbourhood of $z$ belongs to the ultrafilter, since
it imposes only finitely many tests. At any other limit $y$, the
parameter tests give $t_y\ge t$. The letter tests give
$T_i(y)\supseteq T_i$ and no tag retained at $z$ can be excluded
at $y$. Thus $y\le z$. $\blacksquare$
