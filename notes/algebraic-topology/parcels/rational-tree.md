# A homogeneous contractible space that fails local connectedness

Targets TBE-OP-9275 and TBE-OP-11479. The second follows from the first,
since transitive actions have open orbits and a contraction restricts to
a nullhomotopy on each open set. Neither question assumes Hausdorffness.

Take a tree indexed by the integers. Each vertex at level $n$ is given by a
finitely supported rational sequence indexed by $i\le n$. Pad this sequence
by zeros above $n$. At a vertex $x$ of level $n$, fix all labels strictly
before $n$, allow the last label to vary over a rational neighbourhood $U$
of $x_n$ and include every descendant of these vertices. Such sectors form
a neighbourhood basis. A vertex further down a branch has the whole sector
of its own siblings inside the original sector. Changing levels by a common
integer and translating labels independently at each level, with zero
translations sufficiently far to the left, give homeomorphisms. These act
transitively. Different levels are separated in one direction by upper
sets of levels. At equal levels different histories or disjoint rational
intervals distinguish the vertices.

Each point $x$ has a last level $l(x)\le 0$ strictly below its level
through which its labels are all zero. The corresponding vertex $m(x)$
of the zero branch is a common ancestor of $x$ and the level-zero origin.
On the whole sector of the siblings of $x$, the value of $l$ cannot
decrease. Thus $m$ is continuous. Every open set containing an ancestor
contains its descendants, so the identity and the constant map at the
origin both specialise pointwise to $m$. The two specialisation
homotopies give a contraction.

On the sector of all siblings of the origin the zeroth label is continuous
into the totally disconnected rationals. It must be constant on any
connected subset. Every neighbourhood of the origin contains points with
different zeroth labels. Thus there is no connected neighbourhood inside
this sector. This argument even rules out closed connected neighbourhoods
there. The level shift by one has no fixed point.

An overlapping catalogue solution uses all finitely supported sequences,
including arbitrary labels above the current level. The tree in this note
is exactly its Kolmogorov quotient. Clear the unused labels, and include
the resulting sequences by padding with zeros. Cones pull back to cones
in both directions, so both maps are continuous. Clearing the labels and
padding again leaves every open membership unchanged, hence gives the
identity in the separation quotient. This also gives a homotopy
equivalence by specialisation.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
