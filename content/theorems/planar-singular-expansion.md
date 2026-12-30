---
name: 'Expansion near two successive failures of local connectedness'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, locally-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.singular_expansion
---
## Statement

Suppose $K$ is a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and $f:K\to K$ is
continuous and fixed-point-free. There is a point $z\in K$ such
that neither $z$ nor $f(z)$ has arbitrarily small connected
neighbourhoods in $K$, and every relative neighbourhood of $z$
contains $x,y\in K$ with
$$
 |x-y|<|f(x)-f(y)|.
$$

## Proof

In the [variable-radius obstruction](planar-variable-expansion.md)
take constant radii tending to zero. This gives pairs $x_j,y_j$
with $|x_j-y_j|\to0$ which are strictly expanded. For a fixed $a>0$
neither $a$-ball about an image contains a connected subset of $K$
joining the two images. By compactness pass to a subsequence with
$x_j,y_j\to z\in K$. The images converge to $f(z)$.

A connected neighbourhood of $f(z)$ inside $B(f(z),a/2)$ would
contain both images eventually. Its diameter would be at most $a$,
and the strict inequalities in the open ball put it inside
$B(f(x_j),a)$ for all sufficiently large $j$. Likewise, a sufficiently
small connected neighbourhood of $z$ would eventually contain both
inputs and have connected image in $B(f(z),a/2)$ by continuity.
Both alternatives contradict the choice of pairs.

Every neighbourhood of $z$ contains a tail of the expanding pairs.
$\blacksquare$
