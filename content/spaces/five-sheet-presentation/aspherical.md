---
value: false
status: lean
lean: TopologyByExample.Presentation.Five.not_aspherical
---
In the [five-sheeted cover](results/generators.md) omit the open face
for the second relation at label $0$. Its boundary is already
null-homotopic in the remaining complex.

To see this, take paths from vertex $0$ to any labelled vertex, modulo
homotopy fixing the endpoints. Appending lifts of the two petals gives
permutations $A,B$ of these path classes. Put $C=AB^{-1}$. The first
faces give $A^2=B^3$, so $A^2$ commutes with both permutations.
Consequently $D=(C^5)^{-1}A^2$ commutes with $C$. The remaining second
faces say that $D$ fixes every path class ending away from $0$.
But $C$ moves the constant path class at $0$ to one ending at a
different vertex. Commutation and injectivity of $C$ show that $D$
fixes the constant class as well. This proves the claim.

Glue the omitted face to a filling of its boundary in the remaining
complex. This sphere is essential, since collapsing the remaining
complex to a point sends the sphere to a sphere by a map of degree
one up to sign. A covering induces isomorphisms on higher homotopy
groups, so the base is not aspherical. $\blacksquare$
