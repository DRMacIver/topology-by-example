---
value: true
status: lean
lean: TopologyByExample.PermutationLabels.aspherical
---
Fix a labelled coordinate of $e\in E$. Prescribing its label gives
an open neighbourhood disjoint from all its translates by nonidentity
elements. The action is by homeomorphisms, so these translates are
the sheets of a covering over the image of this neighbourhood.

To contract $E$, let $a$ have the identity label at even indices and
blanks elsewhere. At time $t$ keep entry $n$ unchanged if $t<1/(n+2)$,
make it blank at equality and replace it by $a_n$ if $t>1/(n+2)$.
At each positive time a tail coincides with $a$. The inverse image
of a prescribed label at $n$ is open since it is given by the two
strict inequalities with the corresponding label conditions. This
contracts $E$ to $a$.

Coverings induce isomorphisms on all homotopy groups in degrees
at least two. Hence those of $X$ vanish. $\blacksquare$
