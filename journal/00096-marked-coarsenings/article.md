Take two circles and put one mark on each. Interchange the circles,
matching up the marks. This gives a homeomorphism without a fixed point.

Add a second mark to the second circle. We can still send each
circle to the other by a continuous map if the second circle winds twice
around the first. Place the two marks at opposite points so that both land on the
single mark. The map still moves every point. Can a homeomorphism do
the same?

The topology makes the marks visible. Start with the disjoint union
and keep every open set that misses the marks. An open set through a
mark survives only if it misses at most countably many points of the
whole union. A countable intersection of open sets through a mark
still misses only countably many points. Thus no such intersection
can single out a mark. Every unmarked point can still be isolated by
intersecting a decreasing sequence of arcs missing all the marks.

The circles are still visible too. A path in the new topology is a path
in the old one, so the original circles are precisely the path components.
Every homeomorphism therefore permutes the circles and the marks. The
lone mark on the first circle has to stay fixed.

The role of the path test goes much further. Every continuous map into
the space from a compact Hausdorff domain remains continuous, and no new
such maps appear. Even the collection of compact subsets stays the same.
Moving from one mark to two to three does, however, change the covering
dimension at each step.

Here is the obstruction in the case of three marks. Choose one extra
point. For each of the four distinguished points take the complement
of the other three. These four cofinite open sets form a cover. In any
open refinement choose one member through each distinguished point.
All four must be different. The three members through marks miss only
countably many points between them, while the fourth contains an arc.
Some point belongs to all four members, forcing dimension at least
three.

For the matching upper bound, put $k\ge 1$ marks on a regular $T_1$
space. Keep one member of a finite open cover per mark. Only countably
many points remain. Delete the marks from the original cover members
and refine the resulting old open sets by pairwise disjoint old open
pieces over the remainder. The pieces miss the marks, so they remain
open. The multiplicity is at most $k+1$. The dimension is therefore at
most $k$, with equality if every nonempty old open set is uncountable.

On a nonempty finite disjoint union of circles with finitely many marks,
the three tests now have short answers. Dimension counts all marks when
there is at least one. Every continuous self-map has a fixed point
exactly when there is one mark in total. Every homeomorphism has a
fixed point exactly when precisely one circle has a single mark,
however many marks lie on the other circles.
