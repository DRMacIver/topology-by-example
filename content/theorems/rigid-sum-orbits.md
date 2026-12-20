---
name: The orbits of a disjoint sum of copies of a rigid space
kind: general
concerns: {properties: [rigid, homogeneous]}
status: lean
lean: TopologyByExample.RigidSpace.same_orbit_iff
---
## Statement

Let $X$ be [rigid](../properties/rigid.md) and $I$ discrete.
Two points of $X\times I$ lie in the same orbit under the full
homeomorphism group exactly when their first coordinates agree.

## Proof

A permutation of $I$ can carry any point of a fibre $\{x\}\times I$
to any other point of that fibre.

For the converse fix a homeomorphism $g$ and two indices $i,j$.
On copy $i$ of $X$, the set of points sent to copy $j$ is clopen.
On copy $j$, the set sent back to copy $i$ by $g^{-1}$ is likewise
clopen. Identifying both copies with $X$, we obtain a homeomorphism
$f:D\to R$ of clopen subsets of $X$.

The clopen sets $D\setminus R$ and $f(D\setminus R)$ are disjoint.
Exchange them by $f$ and $f^{-1}$, fixing everything else. Rigidity
forces both sets to be empty. Applying this to $f^{-1}$ as well gives
$D=R$. Extending $f$ by the identity off $D$ and using rigidity again
shows that $f$ fixes every point. This applies to each pair of indices,
so $g$ preserves the first coordinate. $\blacksquare$
