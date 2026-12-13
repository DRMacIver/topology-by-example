---
name: Products of well-based spaces with countable first countable spaces are pseudoradial
kind: general
concerns:
  properties: [well-based, countable, first-countable, pseudoradial]
status: lean
lean: TopologyByExample.RadialMore.plank
---
## Statement

If $X$ is well-based and $Y$ is countable and first countable, then
$X\times Y$ is pseudoradial.

## Proof

Suppose $A$ is radially closed in the product and $(x,y)\notin A$.
Each vertical and horizontal section of $A$ is radially closed,
since convergence in one factor gives convergence with the other
coordinate fixed. Both factors are [radial](well-based-implies-radial.md),
so all these sections are closed.

If $x$ has a countable neighbourhood base, then so does $(x,y)$.
If this point belonged to $\overline A$, choosing points of $A$
from a decreasing countable base would give a sequence converging
to it, a contradiction.

Otherwise every countable intersection of neighbourhoods of $x$ is
a neighbourhood. Indeed, choose a member of the decreasing base
inside each neighbourhood. Their indices must be bounded, since
otherwise the chosen members would form a countable base.

Now choose an open neighbourhood $V$ of $y$ with
$(\{x\}\times V)\cap A=\varnothing$, using closedness of the vertical
section. For each $v\in V$ use closedness of the horizontal section
to choose an open neighbourhood $U_v$ of $x$ with
$(U_v\times\{v\})\cap A=\varnothing$. Since $V$ is countable,
$(\bigcap_{v\in V}U_v)\times V$ is a neighbourhood of $(x,y)$
missing $A$. Hence $A$ is closed. $\blacksquare$
