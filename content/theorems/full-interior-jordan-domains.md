---
name: 'Jordan domains inside a full locally connected compact set'
kind: general
concerns: {properties: [compact, connected, locally-connected]}
status: lean
lean: TopologyByExample.jordan_component_interior
---
## Statement

Let $K\subseteq\mathbb C$ be compact and locally connected with connected
complement. Each component $U$ of $\operatorname{int}K$ has a Jordan
curve as boundary. The component is the bounded side of this curve and
its closure is the union of the two.

## Proof

The components of $K$ are open in $K$ and compactness makes them
finite in number. Each has connected complement, since a bounded
complementary domain of any one of them would lie in $K$ and enlarge
that component. Torhorst's theorem applied to the exterior of each
component on the sphere gives a locally connected boundary. Thus
$\partial K$ is locally connected.

The closure of the exterior, with infinity added, is locally connected.
At a boundary point, join nearby exterior points by straight segments
to nearest boundary points. These short segments stay in the exterior
up to their endpoints, and local connectedness of the boundary supplies
a small connected neighbourhood containing the endpoints. A second
application of Torhorst now gives local connectedness of $\partial U$.

Let $H$ be $\overline U$ together with all its bounded complementary
domains. Then $H\subseteq K$, since $\mathbb C\setminus K$ is connected
and unbounded. The same segment argument, first adjoining $U$ to
$\partial U$ and then adjoining the bounded complementary domains of
$\overline U$, gives local connectedness of $H$.

This full continuum has no cut point. A small punctured disc suffices at
an interior point. For $p\in\partial H$, the set $U\cup(\partial H\setminus\{p\})$
is connected since $\partial H\subseteq\overline U$. Any interior point
can be joined to it along a ray missing $p$, stopped at its first exit
from the interior. By the Jordan boundary criterion for a nondegenerate
full locally connected plane continuum without cut points, $\partial H$
is a Jordan curve. Thus $\operatorname{int}H$ is connected. It contains
$U$ and lies in $\operatorname{int}K$, so it is $U$. The Jordan curve
theorem gives $H=\overline U$ and $\partial H=\partial U$. $\blacksquare$
