---
value: false
status: lean
lean: TopologyByExample.MengerCurve.not_abelian_homeomorphisms
---
Permuting the coordinate axes preserves every stage of the construction.
Indeed, it preserves the unit cube and permutes the retained subcubes,
since the rule on ternary digits allows at most one middle digit.
The inverse permutation does the same, so each permutation restricts
to a homeomorphism of $M$.

The [vertex](results/segments.md) $(1,0,0)$ distinguishes the two orders
of applying the swaps of the first two and the last two coordinates.
Swapping the first two coordinates first sends the vertex to $(0,1,0)$
and then to $(0,0,1)$. In the reverse order the first swap fixes the
vertex and the second sends it to $(0,1,0)$. $\blacksquare$
