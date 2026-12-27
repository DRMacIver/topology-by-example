---
name: First homology from a free product of fundamental groups
kind: general
concerns: {properties: [path-connected, trivial-first-homology, torsion-free-homology]}
status: lean
lean: TopologyByExample.FreeProductGroup.firstHomology
---
## Statement

Let $X,Y,Z$ be path connected spaces, with $x\in X$, $y\in Y$,
$z\in Z$. If
$$
\pi_1(Z,z)\cong\pi_1(X,x)\ast\pi_1(Y,y),
$$
then
$$
H_1(Z;\mathbb Z)\cong H_1(X;\mathbb Z)\oplus H_1(Y;\mathbb Z).
$$

## Proof

For any groups $G,H$, the projections from $G\ast H$ that kill
the opposite factor induce a homomorphism
$$
(G\ast H)^{\mathrm{ab}}\longrightarrow
G^{\mathrm{ab}}\times H^{\mathrm{ab}}.
$$
In the reverse direction multiply the images under the two maps
induced by inclusion. This gives a homomorphism because its target
is abelian. The composites are the identity on the images of both
factors, which generate the respective groups. Apply the
[degree-one Hurewicz isomorphism](degree-one-hurewicz.md) to
all three spaces. $\blacksquare$
