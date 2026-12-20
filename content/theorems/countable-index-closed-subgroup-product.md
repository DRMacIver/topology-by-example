---
name: Closed first-countable subgroups of countable index are topological factors
kind: general
concerns:
  properties: [admits-topological-group-structure, first-countable, countable]
status: lean
lean: TopologyByExample.DispersionCosets.product_of_closed
---
## Statement

Let $H$ be a closed [first-countable](../properties/first-countable.md)
subgroup of countable index in a
[topological group](../properties/admits-topological-group-structure.md)
$G$.
With the quotient topology on the space of left cosets, there is a
homeomorphism $G\cong H\times G/H$.

## Proof

[Extend the empty section](countable-index-subgroup-extend-section.md)
to a continuous section $s$ of the projection $q:G\to G/H$. Send $x$ to
$$\big(s(q(x))^{-1}x,q(x)\big).$$
The first coordinate belongs to $H$ because $s(q(x))$ and $x$ are in
the same left coset. The inverse sends $(h,y)$ to $s(y)h$. Both maps
are continuous by continuity of the group operations, the projection
and the section. $\blacksquare$
