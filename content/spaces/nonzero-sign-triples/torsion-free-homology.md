---
value: true
status: lean
lean: TopologyByExample.SignTriples.sheet_torsionFree
---
For a space covered by two contractible open sets, Mayer–Vietoris
embeds each positive-degree homology group in the homology of their
intersection one degree lower. Degree zero is free abelian. Thus it
suffices to find such a cover whose intersection has torsion-free homology.

First take the two complements of the vertices $(0,0,\pm)$. Each contracts
to the remaining vertex on that axis. In order, erase the opposite sign
in the last coordinate wherever it occurs, fill that coordinate with the
chosen sign, then erase the first two coordinates. Consecutive maps are
pointwise comparable and hence homotopic.

The intersection consists of triples whose first two coordinates are
not both zero. Cover it by the two open sets
$$
\{(a,b,c):a\ne 0\text{ or }b=+\},\qquad
\{(a,b,c):a\ne 0\text{ or }b=-\}.
$$
Each contracts by erasing the third coordinate and applying the same
procedure to the second coordinate. Their intersection $a\ne 0$ is
the disjoint union of two open sets, one for each sign of $a$.
Each has a least element and so is contractible. The last intersection
is empty, which completes the argument. $\blacksquare$
