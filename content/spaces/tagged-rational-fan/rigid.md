---
value: true
status: lean
lean: TopologyByExample.TaggedRationalFan.rigid
---
## Proof

The closed points are precisely the comparison points. Removing them
leaves the tags as the relatively closed points, since each $x\in K$
specialises to $a_x$. Among the tags only the right tags $b_y$ are
isolated in $X$. Thus every homeomorphism preserves the two families
of tags separately.

The tags $a_x,b_y$ have a common specialisation precisely when $x\le y$,
and then their only common specialisation is $c_{xy}$. Indeed,
$K\cup\{a_x,b_y,c_{xy}\}$ is an open neighbourhood of $c_{xy}$
containing just those two tags. Reverse inclusion of the sets of
right neighbours thus recovers the well-order on the left tags.
Every automorphism of a well-order is the identity, so all left tags
are fixed. Each right tag is determined by its set of left neighbours,
and each comparison point by its pair of tags. Finally $x$ is the
only point of $K$ specialising to $a_x$, since $K$ is Hausdorff and
any open neighbourhood of $x$ in $K$ becomes open in $X$ on adjoining
$a_x$. $\blacksquare$
