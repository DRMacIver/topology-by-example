---
name: 'Finitely Suslinian boundaries of plane continua'
kind: general
concerns: {properties: [compact, connected, locally-connected]}
status: lean
lean: TopologyByExample.isFinitelySuslinian_frontier_iff
---
## Statement

Let $K$ be a compact connected subset of $\mathbb C$ with connected
complement. Then $K$ is locally connected if and only if $\partial K$
is finitely Suslinian. Equivalently, for every $\varepsilon>0$ only
finitely many members of any disjoint family of subcontinua of the
boundary have diameter at least $\varepsilon$.

## Proof

If $K$ has at most one point, both assertions hold. For the forward implication extend a Riemann map
$\Phi$ from the exterior of the closed unit disc onto $\mathbb C\setminus K$,
fixing infinity, continuously to the unit circle. This is possible by the
Carathéodory extension theorem and local connectedness. Write $\gamma$ for
its restriction to the circle, a surjection onto $\partial K$.

*Unlinked angles.* If $A,B$ are disjoint subcontinua of the boundary, then
$\gamma^{-1}(B)$ lies in a single component of $S^1\setminus\gamma^{-1}(A)$.
Fill the bounded complementary domains of $A$ to get a continuum $H$
with connected complement. The unbounded connected exterior of $K$ lies
in the unbounded component of $\mathbb C\setminus A$. Thus $H\subset K$
and the open set $H\setminus A$ lies in the interior of $K$, missing $B$.

Suppose two directions landing in $B$ are in different components.
On the closed exterior of the unit disc with $\gamma^{-1}(A)$ removed,
choose a continuous real function $h$ equal to one on the component
containing the first direction, zero on the rest of the remaining circle
and zero for $|z|\ge2$. These prescriptions are on disjoint relatively
closed sets, so Urysohn's lemma applies.

Transfer $\exp(2\pi i h)$ to the open exterior of $K$ via $\Phi$ and
give it value one on $K\setminus H$ and at infinity. This function is
continuous, since every limiting inverse coordinate at a boundary point
outside $H$ lies on the remaining circle. It has a continuous real lift
on the sphere minus $H$, a simply connected domain. After composition
with $\Phi$ this lift differs from $h$ by a constant integer on the open
exterior of the disc. Passing to the two radial limits gives different
values of the lift on $B$, impossible since it is integer valued there.

*Finitely many intersection patterns.* Cover the circle by finitely many
connected arcs whose images have diameter less than $\delta=\varepsilon/7$.
Record for each subcontinuum which arc images meet it. For $A$ of diameter
at least $\varepsilon$, choose $p\in A$ with another point more than
$6\delta$ away. Connectedness gives three points at distances
$2\delta,4\delta,6\delta$ from $p$. Choose one covering arc for each
point, with that point in its image. The arcs are pairwise disjoint by
the diameter bound, and their images all miss $p$.

If a disjoint $B$ had the same record, all three arcs would meet
$\gamma^{-1}(B)$. Cut the circle at a direction landing at $p$. The
three arcs become disjoint intervals and the component containing
$\gamma^{-1}(B)$ is also an interval. Since the latter meets all three,
it contains the middle one. This is impossible since every chosen arc
meets $\gamma^{-1}(A)$. Thus the finite list of records distinguishes
the members of any such disjoint family.

*Converse.* The boundary is connected by unicoherence of the sphere,
applied to $K$ and the closure of its exterior in the sphere. The
[local connectedness criterion](finitely-suslinian-hereditary.md) applies
to the boundary itself. At a boundary point take a small connected boundary
neighbourhood and adjoin short segments from nearby interior points to their
nearest boundary points. These lie in $K$ and give arbitrarily small
connected neighbourhoods in $K$. $\blacksquare$
