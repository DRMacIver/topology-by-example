---
name: Hurewicz selection and a σ-compact factor
kind: transfer
operator: product
clauses:
  - [~arg1.hurewicz, ~arg2.sigma-compact, result.hurewicz]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.prod_sigmaCompact
---
## Statement

If $X$ has [the Hurewicz property](../properties/hurewicz.md) and $Y$ is [σ-compact](../properties/sigma-compact.md),
then $X\times Y$ has the same property. The same holds with the factors exchanged.

## Proof

Choose increasing compact sets $K_n$ covering $Y$, and let $\mathcal U_n$
be open covers of the product. For each $x\in X$, finitely many members
of $\mathcal U_n$ cover $\{x\}\times K_n$. Their union contains
$W_{n,x}\times K_n$ for an open neighbourhood $W_{n,x}$ of $x$.
Indeed, take open rectangles inside the union around the points of the fibre,
choose finitely many whose second factors cover $K_n$, and intersect
their first factors.

Use [indexed Hurewicz selection](hurewicz-indexed-selections.md) on the
covers $(W_{n,x})_{x\in X}$. In round $n$ take the finitely many original
cover members used for the selected neighbourhoods. A point $(x,y)$
is covered eventually, since $y$ eventually lies in $K_n$ and $x$ eventually
lies in one of the selected neighbourhoods. $\blacksquare$
