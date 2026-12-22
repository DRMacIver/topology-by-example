---
name: "Factoring a vanishing homology class through dimension at most one"
kind: general
concerns: {properties: [unique-sequential-limits, has-countable-dispersion-set, compact, first-countable, t2, dim-at-most-one]}
status: lean
lean: TopologyByExample.DispersionCompact.homology_support
---
## Statement

Let $A$ be compact, Hausdorff and [first countable](../properties/first-countable.md),
and let $X$ have [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Suppose a continuous map $f:A\to X$ sends $v\in H_n(A;R)$ to zero in
singular homology over a commutative ring $R$, where $n\ge 0$.
Then $f=i\circ g$ for a continuous map $g:A\to K$ with $g_*v=0$
and a continuous injection $i:K\to X$ from a compact Hausdorff space
of [dimension at most one](../properties/dim-at-most-one.md).

## Proof

Represent $v$ by a cycle $z$ and choose a singular chain $c$ in $X$
with $\partial c=f_\#z$. Form the disjoint union of $A$ and one
standard simplex for each of the finitely many simplices in $c$.
This space is compact, Hausdorff and first countable. Map it to $X$
by $f$ on $A$ and the specified singular simplex on each other summand.

Apply the [compact factorisation](unique-limits-dispersion-factor.md)
to this map. Restriction to $A$ gives $g$, and the remaining summands
give a chain $d$ in $K$ with $i_\#d=c$. Then
$$
 i_\#(\partial d)=\partial c=f_\#z=i_\#(g_\#z).
$$
Distinct singular simplices remain distinct under composition with $i$,
so the induced map on free modules of chains is injective. Thus
$\partial d=g_\#z$, proving $g_*v=0$. $\blacksquare$
