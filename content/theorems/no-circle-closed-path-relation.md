---
name: Closedness of the path relation in closed subsets of a contractible space without circles
kind: general
concerns: {properties: [contractible, t2, path-connected], spaces: [circle]}
status: lean
lean: TopologyByExample.NoSimpleClosedCurve.isClosed_joinedIn
---
## Statement

Let $X$ be a [contractible](../properties/contractible.md)
[Hausdorff](../properties/t2.md) space containing no
[circle](../spaces/circle/index.md). For any closed $F\subseteq X$ the set
$$
 \{(x,y)\in X^2\mid x,y\text{ can be joined by a path in }F\}
$$
is closed in $X^2$.

## Proof

The two projections $X^2\to X$ are homotopic because each is homotopic
to the same constant map. Apply the
[closedness theorem for homotopic maps](no-circle-closed-path-parameters.md).
$\blacksquare$
