---
name: 'Detecting homology of open sets by punctures'
kind: general
concerns: {properties: [topological-manifold, embeddable-in-euclidean-space]}
status: lean
lean: TopologyByExample.EuclideanDetection.detect
---
## Statement

Let $U$ be open in a $d$-dimensional real normed space $E$, with
$d\ge2$, and let $F$ be a field. For $m\ge d-1$, a class in
$H_m(U;F)$ is zero if, in the case $m=d-1$, it maps to zero in
$H_m(E\setminus\{p\};F)$ for every $p\notin U$. In particular
$H_m(U;F)=0$ for $m\ge d$.

## Proof

First take $U=E\setminus K$ with $K$ compact. For a nonempty compact convex
$K$, project radially from any $p\in K$ to a sphere about $p$ enclosing $K$.
Moving along the rays is a deformation retraction, both for the complement
of $K$ and for the complement of $\{p\}$. This gives the result for one
convex set. The empty set gives a contractible complement.

For a finite union $A\cup B$ of compact convex sets, take $B$ to be
the last set. Apply Mayer–Vietoris to the complements of $A$ and $B$.
The group in degree $m+1$ on the complement of $A\cap B$ vanishes
by induction, since $A\cap B$ is a union of fewer compact convex sets.
Thus the maps to the two individual complements jointly detect the class.

For a general compact $K$, cover it by finitely many closed balls
missing a compact support of the cycle. In degree $d-1$ one needs
each point test to hold on the balls. A bounding chain avoiding a
point of $K$ misses a whole neighbourhood by compactness, so choose
the balls inside such neighbourhoods. The finite union argument
now applies.

Finally, for arbitrary $U$, take an open ball $B$ containing the
cycle's support. Put $V=U\cap B$ and $K=\overline B\setminus V$.
In $E\setminus K$ the cycle passes the point tests for $p\notin U$
by hypothesis, and for $p\notin B$ because the cycle lies in a ball.
Thus it bounds there. Map $E\setminus K$ to $U$ by the identity on
$V$ and a constant on the exterior of the closed ball. These are
disjoint open pieces, and this map fixes the cycle. The case of
empty $U$ is immediate. $\blacksquare$
