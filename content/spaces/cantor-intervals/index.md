---
name: Rational intervals over Cantor space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CantorIntervals.Space
  module: TopologyByExample.Spaces.CantorIntervals
forms:
  subject: the space of rational intervals over Cantor space
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ have the product topology. Over each $x\in C$
place one point $(x,r,s)$ for each pair of rationals $r<s$.
For an open neighbourhood $U$ of $x$ in $C$ and a rational $t>s$,
take as basic neighbourhoods of $(x,r,s)$ the sets
$$
B(x,r,t,U)=\{(y,p,q):y\in U,\ q<t,\ y=x\implies p\le r\}.
$$
The cut on the right endpoint applies throughout $U$. The cut on the
left endpoint applies only over $x$.

At a centre, intersect two such neighbourhoods by intersecting the
sets $U$ and taking the smaller of the two upper bounds $t$. At another
point of the same fibre one can lower the bound on the left endpoint
to that point's left endpoint. Over $y\ne x$ one can shrink $U$ to
$U\setminus\{x\}$, so the cut over $x$ presents no further restriction.
These sets therefore form an open basis.

## Description

The constant intervals $(x,0,1)$ form a
[copy of Cantor space](contains-cantor-set.md). More generally,
sections with constant right endpoint are continuous even if the left
endpoint varies arbitrarily. Restricting such a section to a clopen
cylinder and then decreasing its endpoints gives
[compact neighbourhoods](locally-compact.md) inside every prescribed
neighbourhood.

The space is [$T_0$](t0.md), [separable](separable.md) and
[first countable](first-countable.md). Yet every compact set containing the indicated copy of Cantor space has
[uncountable outer character](countable-type.md).
