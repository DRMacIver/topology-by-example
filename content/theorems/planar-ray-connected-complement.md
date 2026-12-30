---
name: A closed ray does not separate the plane
kind: general
concerns: {properties: [connected, has-cut-point, contractible]}
status: lean
lean: TopologyByExample.ChartWGroup.ray_complement
references:
  - {source: hatcher-algebraic-topology, locator: "Proposition 2B.1(a)", note: "complements of embedded discs in spheres, which gives the case of a compact arc"}
---
## Statement

If $r:(0,1]\to\mathbb C$ is an embedding with closed image, its
complement is nonempty and [connected](../properties/connected.md).

## Proof

The image cannot be the whole plane. Removing an interior point
disconnects $(0,1]$, whereas the punctured plane is connected. Fix
$y$ outside the image. The formula
$$
a(t)=\frac1{r(t)-y}\quad(0<t\le1),\qquad a(0)=0
$$
defines an embedding of $[0,1]$ into the plane. Indeed it is injective,
and continuity at zero follows because $r(t)$ escapes every compact
set as $t\downarrow0$. The inverse image of each compact set under the
closed embedding $r$ is compact and hence bounded away from zero.

The image of $a$ is a compact contractible set, so its
[complement is connected](compact-planar-set-connected-complement.md).
Under $w\mapsto w^{-1}+y$ that complement maps continuously onto
$\mathbb C\setminus(r((0,1])\cup\{y\})$. The latter is dense in the
open set $\mathbb C\setminus r((0,1])$ since the plane has no isolated
points. Adding $y$ back preserves connectedness. $\blacksquare$
