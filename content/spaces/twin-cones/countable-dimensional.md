---
value: true
status: lean
lean: TopologyByExample.TwinCone.countableDim
---
## Proof

Cover the plane and the circle by countably many zero-dimensional
subspaces, using the [rational and irrational parts](../../theorems/rationality-patterns.md) of each real
coordinate. For each choice $B$ in the plane and $A$ in the circle,
take the subspace of $F$ with $z\in B$ and, whenever $z\in L$,
$u(z)\in A$.

At an unsplit point the clopen neighbourhoods in $B$ pull back to a
base in this subspace. At a point over $p\in L$, retain just the pair
$(z,u(p))$. In the resulting metrizable second-countable image the
closed fibre at $p$ embeds in $A$, and its complement embeds in $B$,
since away from $p$ the direction is determined continuously by $z$.
This open complement is a countable union of closed subsets of the
image. The [closed sum theorem for dimension zero](../../theorems/zero-dimensional-countable-closed-sum.md) now gives a clopen
base for the image. Pulling it back refines all [sectors at $p$](index.md).
This proves that each of the chosen subspaces is zero-dimensional.

The countable cover so obtained for $F$ gives one for the cylinder
by taking products with the rational and irrational parts of the
interval. The cone away from its tip embeds in that cylinder, and
the tip contributes one singleton. Combine the covers of the two
cones. $\blacksquare$
