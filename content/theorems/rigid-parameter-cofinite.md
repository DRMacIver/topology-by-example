---
name: Preserving the classes of almost all circle coordinates
kind: general
concerns:
  properties: [path-connected, contractible]
  spaces: [rigid-parameter-space]
status: lean
lean: TopologyByExample.GateRigid.projection_of_circles
---
## Statement

Let $U$ be open in the [rigid parameter space](../spaces/rigid-parameter-space/index.md).
Write $c_j:B\to S^1$ for the first coordinate of cell $j$.
Suppose $f:U\to B$ is continuous and $c_j\circ f$ is homotopic
to $c_j|_U$ for all but finitely many $j$. Then $p\circ f=p|_U$.

## Proof

For any $x\in U$ restrict each available homotopy to the circle
obtained by varying cell $j$ along the rim while keeping all other
data of $x$ fixed, whenever this circle lies in $U$. The initial
circle map is squaring. Apply the
[single-cell test](rigid-parameter-circle-test.md) at $x$.
$\blacksquare$
