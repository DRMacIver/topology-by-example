# Bounded finite-Helly test

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

The requested universal finite-Helly statement has **not been proved or refuted** in this parcel. This includes the weaker version for closed connected subspaces without dispersion points in a Polish biconnected space. No literature search was made.

The question is whether finitely many nondegenerate connected subspaces of a T1 biconnected space must have a common point. Pairwise intersection is already proved in the repository. It must not be silently strengthened to finite intersection.

## 1. What follows directly

An ambient dispersion point belongs to every nondegenerate connected subset, so finite Helly is immediate when the ambient space has a dispersion point. Without T1, the indiscrete three-point space is a counterexample: its three two-point subsets are connected, pairwise intersect, and have empty triple intersection. This example does not answer the requested T1 case.

Suppose a counterexample exists, and choose an empty-intersection family C_1,...,C_m with m as small as possible among all finite families of nondegenerate connected subsets of the given space. Then m is at least three and every pairwise intersection C_i intersect C_j is totally disconnected. Indeed, if such an intersection contained a nondegenerate connected E, replacing C_i and C_j by E would give an empty-intersection family of size m-1.

For closed C_i satisfying this minimality condition, these pairwise intersections are closed totally disconnected sets. Minimality here is among all connected families, not merely among closed no-dispersion-point families: the replacement E need not meet those extra conditions. In a three-member failure, pairwise intersections are totally disconnected directly, without that qualification, because any connected nondegenerate subset of one pairwise intersection would have to meet the third member.

Each C_i intersect C_j is a dispersion set in C_i: any nondegenerate connected subset of C_i avoiding C_j would contradict biconnectedness. If the C_i have no dispersion points, every pairwise intersection is infinite, by the existing finite-intersection/common-dispersion-point theorem. For a closed three-member failure, each C_i therefore has two disjoint closed infinite totally disconnected dispersion sets. Such a two-core condition alone is not a contradiction; the nonseparable CH example already has disjoint closed countable dispersion sets.

The finite-dispersion theorem does not immediately give a larger Helly theorem. In particular, from dispersion points of separate connected subspaces one cannot infer that their finite union has a finite dispersion set: a finite union of totally disconnected subspaces need not be totally disconnected. The earlier compact-trace finite-intersection result supplies an actual common compact countable transversal and uses its clopen partitions; no such transversal has been obtained here.

## 2. The existing CH example does satisfy finite Helly

This stronger property follows from the actual curve requirements, rather than from biconnectedness alone. Let M be the constructed carrier, D its countable dense core, and W the nonempty retained open strip. For every nondegenerate connected S subset M,

    (D minus S) intersect W is nowhere dense in W.

Otherwise D minus S is locally dense in a retained strip rectangle and is therefore a GoodTrace. Its enumerated separating curve J satisfies M intersect J subset D minus S. But S is dense in the ambient continuum, and connectedness forces it to meet J. This is a contradiction.

Consequently, for finitely many nondegenerate connected S_i subset M, the set

    D intersect W intersect intersection_i S_i

is dense in W and in particular nonempty: a finite union of the relatively nowhere dense complements cannot exhaust an open subset of W, and D is dense. The claim is density in the retained strip, not density throughout the entire ambient continuum; GoodTrace tests strip rectangles only.

The continuous carrier map from the complete CH amalgam is light and has singleton fibers over D. Images of nondegenerate connected subsets are therefore nondegenerate connected subsets of M. Their common core point lifts to a common point of all the original subsets. Thus the actual complete CH example has finite Helly, including for connected subsets which are not closed.

The relevant existing declarations are `dense_connected_subset`, `carrier_mem_of_mem_curve`, the definition of `GoodTrace`, and `LocalCurve.separating_carrier.inter_nonempty`. No new Lean result is claimed here.

## 3. A possible triangle construction, with its precise gap

Partition D into three sets D_01,D_02,D_12, each dense in W. The same argument shows that every pair of nondegenerate connected subsets of the complete CH example intersects the lift of each D_ij. These three lifted sets are disjoint closed discrete subsets of its discrete core.

One can therefore glue three closed copies of the complete example, identifying copy i with copy j only on D_ij. The three copies are connected and have empty triple intersection, and any connected nondegenerate subsets lying individually in two different copies intersect at the corresponding interface. This does **not** verify biconnectedness of the whole gluing. A connected subset can traverse several closed pieces while each of its intersections with an individual piece is totally disconnected. The finite closed cover does not prevent this. Thus the gluing is only a possible counterexample mechanism with an unproved essential property, not a counterexample.

The bounded conclusion remains that finite Helly is unresolved here. The CH example's stronger core trace property cannot be promoted to a theorem about arbitrary biconnected spaces.

## 4. Later direct progress: pairwise core localization

A subsequent attack proves a useful statement for Polish members, with independent parent and P3 checks: if C_0,C_1 are nondegenerate connected Polish subspaces of a biconnected space, their intersection contains a countable dispersion set for at least one member. The full least-closure and simultaneous Bernstein-allocation proof is in `n-strong-core.md`, section 5. It does not require the ambient space to be Polish, or the two subspaces to be closed or dispersion-free.

For a hypothetical Polish three-member Helly failure, this gives a directed core relation on its three members, with at least one direction for each pair. Every resulting core misses the third member. It does not establish transitivity: a directed cycle remains possible, and two outgoing arrows merely give two disjoint countable dispersion sets in one member. Neither configuration has been excluded. Thus the pair-localization theorem is actual progress, while finite Helly remains unproved.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
