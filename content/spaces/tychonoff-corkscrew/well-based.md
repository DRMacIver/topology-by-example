---
value: true
status: lean
lean: TopologyByExample.RadialMore.corkscrew
---
The quotient map $q$ is closed. Indeed, saturating a closed set adds
in each level only closed subsets of the two glued edges from adjacent
levels. If the original set misses one end it avoids an entire tail
there, so the saturated set still avoids a tail, shortened by one level.
Thus the saturation is closed.

At either end the images of the corresponding tails together with the
end form a countable base. Each is a neighbourhood, since the complement
of the image of the closed set outside that tail is an open neighbourhood
inside it. Choose the tails decreasing towards the end.

For any other point, its representatives are copies of the same
$y$ in one or two levels. Take a decreasing well-ordered base at
$y$ in the [deleted plank](../deleted-tychonoff-plank/well-based.md).
For each basic neighbourhood take its copies in those levels, and
map their union under $q$. This gives a neighbourhood by closedness
of $q$, using the complement of the image of the closed set outside
the interiors of these copies. These images decrease and form a base,
since any open neighbourhood pulls back to neighbourhoods in each
of the finitely many levels involved. $\blacksquare$
