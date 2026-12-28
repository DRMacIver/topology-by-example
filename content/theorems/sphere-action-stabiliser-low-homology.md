---
name: Low homology of a stabiliser for an action on a sphere
kind: general
status: lean
lean: TopologyByExample.CWGMV.fibre_bijective_low
concerns:
  properties: [admits-topological-group-structure, path-connected]
---
## Statement

Let a topological group $G$ act continuously on the unit sphere of a
real inner product space. Fix a unit vector $u$ with
[path connected](../properties/path-connected.md) stabiliser $F$.
Suppose the orbit map $g\mapsto gu$ has continuous sections off $u$
and off $-u$, and the unit sphere in $u^\perp$ is homeomorphic to $S^k$.
For $0<j<k$ the inclusion $F\hookrightarrow G$ induces an isomorphism
$$
H_j(F;\mathbb Z)\longrightarrow H_j(G;\mathbb Z).
$$

## Proof

Use integral coefficients throughout. Let $A$ and $B$ be the inverse images
of the complements of $-u$ and $u$, respectively. Over either complement
a section $s$ gives product coordinates
$$
g\longmapsto (gu,s(gu)^{-1}g),\qquad (x,f)\longmapsto s(x)f.
$$
Each punctured sphere is contractible by stereographic projection. The
sphere minus both poles retracts by deformation onto the equator, by
shrinking the component parallel to $u$ to zero and renormalising.
Thus $A$ and $B$ have the homotopy type of $F$.

In the coordinates from $A$, the inclusion $A\cap B\hookrightarrow A$
corresponds up to homotopy to projection $S^k\times F\to F$. By the
[sphere product formula](sphere-product-homology.md) this induces an
isomorphism in degrees $j-1$ and $j$.
In the Mayer–Vietoris sequence of $A,B$, the boundary from $H_j(G)$
therefore vanishes, since its composite with the inclusion into $A$ is
zero. Each class in $H_j(G)$ comes from a pair in $H_j(A)\oplus H_j(B)$.
Subtracting the image of a unique class from $H_j(A\cap B)$ makes its
first component zero. Exactness now identifies $H_j(B)$ with $H_j(G)$.

For the section $s$ over the complement of $u$, the map
$f\mapsto s(-u)f$ identifies $F$ with a fibre in $B$ whose inclusion
is a homotopy equivalence. Its composite into $G$ differs from the
stabiliser inclusion by a left translation, a homeomorphism. $\blacksquare$
