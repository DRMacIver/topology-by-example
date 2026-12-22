---
value: true
status: lean
lean: TopologyByExample.TaggedTightSigma.rigid
---
## Proof

Write $u\prec v$ if $u\ne v$ and every open neighbourhood of $v$
contains $u$. A homeomorphism preserves this relation. For $x\in K$
the point $x$ has no predecessors, since $K$ is open and Hausdorff.
For $a_x,b_x,c_{xy}$ the predecessor sets are respectively
$$
\{x\},\qquad \{x,a_x\},\qquad
\{x,y,a_x,a_y,b_y\}.
$$
Indeed, the implications defining the topology force the listed
points. They suffice, since any other point of $K$ can be omitted
by choosing an open neighbourhood in $K$ of the required original
points and adjoining just the required tags and the given point.

The four types are therefore invariant. The unique original predecessor
identifies the index of each $a_x$ and each $b_x$. At $c_{xy}$ the
unique predecessor of type $b$ identifies $y$, leaving $x$ as the
other original predecessor. Thus a homeomorphism induces a permutation
of $K$ preserving $<$. Such a permutation fixes every point by
well-ordered induction. The predecessor sets then determine every
remaining point. $\blacksquare$
