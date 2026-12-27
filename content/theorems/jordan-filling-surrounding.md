---
name: 'Surrounding a hole by an ambient circle'
kind: general
concerns: {properties: [compact, locally-connected]}
status: lean
lean: TopologyByExample.exists_homeomorph_image_sphere_subset_of_mem_filledHull
---
## Statement

Let $L$ be a locally connected compact subset of the plane. If $x$
lies in a bounded component of $\mathbb C\setminus L$, there is a
homeomorphism $e$ of the plane with $e(0)=x$ and $e(S^1)\subseteq L$.

## Proof

Fill all bounded complementary domains of $L$ to form $H$.
Its complement is the unique unbounded domain, and $H$ is compact
with $\partial H\subseteq L$. Local connectedness passes to $H$.
Indeed at a point of $L$ take a small connected neighbourhood in
$L$. Each new point sufficiently close to the given point joins a
nearest point of $L$ by a segment in $H$. These nearest points are
in the chosen neighbourhood and the segments stay small. Adjoining
them gives a connected neighbourhood in $H$. The new points themselves
are interior points.

Now $x\in\operatorname{int} H$. The component $V$ of this open set
containing $x$ is a [Jordan domain](full-interior-jordan-domains.md).
It is open and relatively closed in $\operatorname{int} H$, so
$\partial V\subseteq\partial H\subseteq L$. The Schoenflies
theorem gives plane coordinates taking the unit disc onto $V$.
One can adjust the image of the centre to $x$ by a disc
homeomorphism extended to the plane. $\blacksquare$
