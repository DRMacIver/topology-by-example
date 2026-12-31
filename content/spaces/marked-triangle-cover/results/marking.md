---
name: Forgetting the marking
order: 2
status: lean
lean: TopologyByExample.TriangleGroups.Marked.marking
---
## Statement

The natural map $X\to M$ is a covering with $221$ sheets.

## Proof

In the [table of pairs](../index.md) the involution $s$ fixes
only $0$. Following $st$ from $0,3,4,5$ gives four disjoint cycles
of length $55$, leaving just $1$ fixed. Since $t$ rotates the rows,
$$
s^2=t^{17}=(st)^{55}=1.
$$
These are the relations of the even triangle group. As in the
[construction of the label maps](../../../theorems/triangle-fibre-product-perfect.md),
one may let the reflections exchange two copies of the sheets using
$t,s^{-1},1$ in one direction and their inverses in the other.

Every row after the first has its initial entry paired with
an entry of the first. Hence the action of $D$ is transitive.
The projection $\Gamma\to D$ is onto since $\lambda'$ is onto.
Thus $\Gamma$ also acts transitively, and $\Pi$ is the stabiliser
of sheet $1$. A neighbourhood evenly covered by the
[universal cover of $M$](../../triangle-fibre-product-manifold/results/covering.md)
has sheets indexed by $\Gamma$. Quotienting by $\Pi$ groups them
into $[\Gamma:\Pi]=221$ sheets. $\blacksquare$
