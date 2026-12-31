---
name: Integral homology of an aspherical space from a free resolution
kind: general
concerns:
  properties: [aspherical, path-connected, torsion-free-homology]
status: lean
lean: TopologyByExample.TriangleGroups.Dual.from_resolution
---
## Statement

Let $X$ be path connected and [aspherical](../properties/aspherical.md)
and let $G\cong\pi_1(X,x)$. Suppose
$$
\cdots\longrightarrow C_2\longrightarrow C_1
\longrightarrow C_0\longrightarrow\mathbb Z\longrightarrow 0
$$
is exact, each $C_n$ free abelian on a set $B_n$ with a free
$G$-action, each differential equivariant and the last map the
sum of coefficients. Form the orbit complex $\bar C$ by replacing
$B_n$ by $G\backslash B_n$ and using the induced differentials.
Write $\bar z$ for the projection of a chain $z$.

For $n>0$ there is a surjection from the subgroup of $C_n$
consisting of chains $z$ with $\partial\bar z=0$
onto $H_n(X;\mathbb Z)$. Its kernel consists of the $z$ with
$\bar z=\overline{\partial w}$ for some $w\in C_{n+1}$.
In particular $H_n(\bar C)\cong H_n(X;\mathbb Z)$.

## Proof

Mark each singular simplex of $X$ by a homotopy class of paths
from $x$ to its first vertex, transported along the simplex to each
point. Upon passing to the face omitting
that vertex, append the first edge to the path. The resulting
augmented chain complex is a free resolution over $G$.
Indeed the fundamental group acts freely and transitively on the markings
of a given simplex, and asphericity makes the marked complex exact.
For the latter, a finite marked cycle admits a cone simplex by
simplex. Use the chosen paths in degree zero. For an edge the two
markings make the triangular boundary null-homotopic, and in higher
degrees the necessary sphere maps extend by asphericity.
Taking orbits forgets the markings and recovers the singular chains.

Construct augmentation-preserving equivariant chain maps between
the two resolutions in both directions. In degree zero send a
representative of each basis orbit to a chain of augmentation one.
In subsequent degrees the required boundary of the image has
already been determined and admits a filling by exactness. Choose
one for each orbit representative and extend equivariantly.
Freeness on each basis makes this unambiguous.

The same induction makes the composite on either resolution
equivariantly chain homotopic to the identity. At each step fill
the difference between the two images after subtracting the
homotopy already chosen on the boundary. These maps and homotopies
descend to the orbit complexes. Thus they induce inverse
isomorphisms on homology. All chains downstairs lift term by term,
giving the stated surjection and kernel. $\blacksquare$
