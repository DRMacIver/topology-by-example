# Generic countable deletion from a Polish dispersion-point space

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

Let C be a nontrivial connected Polish space with dispersion point p, and let E be a countable subset of C minus {p}. Write

    R = {A subset E : C minus A is connected}.

The proposed conclusion that R is comeager is not established here. No counterexample has been obtained either. The following direct reductions are checked; none assumes descriptive regularity of R.

## 1. Exact separator formulation and finite-change invariance

Every C minus A is dense in C, since C is crowded and Polish. If C minus A has a separation into U and V, the closed set

    S = closure_C(U) intersect closure_C(V)

is contained in A and separates C. Indeed the closures cover C by density, their complementary open sets are disjoint, and each contains the corresponding nonempty relative side. Conversely, a closed separator S contained in A still separates C minus A: its two nonempty open sides cannot be exhausted by a countable set. Thus failure of R is exactly containment of some closed separator of C lying in E.

R is downward closed. If A is in R, C minus A remains a connected space with dispersion point p. Finite deletion away from p preserves connectedness by the already established finite-deletion theorem for dispersion-point spaces. Consequently R is invariant under finite symmetric differences. Its complement is likewise invariant. If R has the Baire property, the category zero-one law applies, but this alone does not determine which alternative holds.

The disconnectedness coding through a fixed dense countable subset of C minus E gives only the previously checked Sigma^1_2 upper bound for the complement of R. No Baire property follows from that bound in ZFC.

## 2. The finite-clopen-patch criterion

Suppose every point of A belongs to a clopen subset H of C minus {p} such that A intersect H is finite. Then C minus A is connected. No countability of the patch family is needed.

First, H union {p} is connected. A nonempty relatively clopen part of this space avoiding p would also be clopen in C, contradicting connectedness. It is a dispersion-point space with apex p. Its complement of the finite set A intersect H is therefore connected.

Given a continuous binary coloring of C minus A, its restriction to each (H minus A) union {p} is constant with the color of p. Assign that same color to every deleted point. The resulting coloring of C is continuous at each deleted point, using its patch. At a retained point of the other color, a monochromatic neighborhood cannot meet a deleted point: the latter's patch has only finitely many deletions and supplies a retained point of the apex color in the intersection. At retained points of the apex color, continuity is immediate. The extension is therefore constant, proving the criterion.

This gives removable infinite subsets by selecting at most one point in each of infinitely many pairwise disjoint clopen patches. It does not directly prove comeagerness. For every fixed patch H with E intersect H infinite, a generic A intersects H infinitely. If each relevant clopen neighborhood has infinite E-trace, the finite-patch criterion supplies no generic neighborhood at those points.

## 3. The current strip models support the conjectured generic behavior

For the actual collapsed strip seed, take E to be one internal midpoint row. Its complete removal separates off an upper region. Nevertheless a generic retained subset of that row has coordinate-dense midpoint set, since the horizontal base has a countable base and every basic window contains infinitely many midpoint coordinates. The checked crossing proof only needs that retained density. It follows that R is comeager in this particular model, even though R need not be closed under finite unions: two dense halves can each be removable while their union is not.

The same countable-density mechanism handles deletion from countably many fixed rows. This verifies current examples but supplies no general reduction of arbitrary countable E to such rows. In particular, no countable family coinitial among all closed separator traces has been proved to exist. The universal comeagerness question remains open in this investigation.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
