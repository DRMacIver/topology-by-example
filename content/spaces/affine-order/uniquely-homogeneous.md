---
value: true
status: lean
lean: TopologyByExample.Spaces.AffineOrder.uniquelyHomogeneousSpace
---
Left translations are order automorphisms and hence homeomorphisms.
Conversely, a homeomorphism preserves the order because $x\le y$
means every open neighbourhood of $x$ contains $y$.

The upper covers of $x$ are exactly the four points $xf_i$. Indeed,
a sequence of two or more steps supplies an intermediate element,
and cannot have the same endpoint as a single step since each step
doubles the slope.

For the cover $xf_i$, count its upper covers that also cover some
$xf_k$ with $k\ne i$. The equality $xf_i f_j=xf_k f_l$ holds exactly
when $i+2j=k+2l$. The four lists of possible offsets $i+2j$ are
$$
\{0,2,4,12\},\quad \{1,3,5,13\},\quad
\{2,4,6,14\},\quad \{6,8,10,18\}.
$$
Respectively $2,0,3,1$ entries also occur in another list. These
distinct counts recover the label $i$ from the order.

Thus every homeomorphism $h$ satisfies $h(xf_i)=h(x)f_i$. It commutes
with right multiplication by every generator and its inverse, so
$h(x)=h(1)x$ for every $x$. Exactly one left translation takes any
given element to any other. $\blacksquare$
