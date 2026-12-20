Take a loop and go around it three times. Suppose this longer loop
can be filled by a disk. Can the original loop be filled?

A picture suggests a way to find out. Draw a circle. Glue the rim
of a disk to it so that the rim wraps three times around the circle.
The original loop tells us how to map the circle into our space and
the filling tells us how to map the disk. The two instructions agree
on the rim. We have **one map on a compact space**.

### Keeping the relation

A factorisation of the original loop through another space would
leave us looking for a filling in that space. With the disk attached,
the first map in any factorisation already supplies the filling.
We can even deform the whole map before factoring. If the circle
contracts in the intermediate space, we can carry that contraction
forward, then use the deformation to contract the original loop.

For singular homology the same idea works with a cycle and a chain
whose boundary is, say, three times that cycle. There are only
finitely many simplices in these two chains. Glue their matching
faces and the boundary equation survives on the resulting compact
space. This is the starting point of the homology argument, following
work of Eda and Kawamura on one-dimensional spaces.

### A space at a time

Suppose every map from a compact metrizable locally connected space
can be deformed to factor through a Hausdorff space of covering
dimension at most one. The intermediate space can change with the
map. The paper shows that in this setting the answer to the loop
question is yes, for every positive number of traversals. All
fundamental groups and integral homology groups are torsion-free,
and homotopy and integral homology vanish above degree one.

For a weak Hausdorff space of dimension at most one the image of
each test map does the job. There is another route if convergent
sequences have unique limits and deleting countably many points
leaves a totally disconnected space. Identify points of the domain
with equal images. This gives a compact Hausdorff quotient with the
same countable deletion property, which forces its dimension down
to at most one. The quotient maps continuously and injectively into
the original space. That is enough to carry the contractions back.

Finally suppose that for every $x$ there is a $y\in\overline{\{x\}}$
whose singleton is closed. If a closed point and a countable closed
discrete set missing it can always be separated by disjoint open
sets, we can move each value $x$ of a test map to such a $y$ at the
very last instant. The resulting map is continuous and has Hausdorff
image. If the original space has dimension at most one or a countable
dispersion set, this compact image has dimension at most one, so the
test applies.
