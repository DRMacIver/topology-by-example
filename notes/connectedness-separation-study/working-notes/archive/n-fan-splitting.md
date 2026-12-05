# Why the countable fan mechanism remains splittable

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

Status: direct mathematical lemmas, not Lean-formalized. P2 independently checked the substantive high-coordinate fusion argument in section 3 on 2026-12-04; that audit passed. These lemmas exclude the completed double-fan construction and a broader class of countable replacements. They do not establish a splitting theorem for every Polish cut diagram.

## 1. Countably many sequence legs can always be retained in both colors

Let E be countable and let (S_j) be a countable family of infinite subsets of E. There is a partition E=E_0 disjoint union E_1 such that E_i intersects S_j infinitely for every i and j.

Enumerate all requests (i,j,k). At each request choose a fresh point of S_j, avoiding the finitely many points selected earlier, and assign it color i. Assign any unselected points arbitrarily. The selected points for the requests with fixed i,j witness infinite intersection.

No disjointness, almost disjointness, or finite multiplicity among the sets S_j is needed. Thus reusing edge indices between countably many prescribed sequence legs does not remove this splitting mechanism.

Consider any countable system of double-fan gadgets, with arbitrary apex attachments, arbitrary metric scales, and an eventual completion. Suppose its connectedness proof consists of the following two facts:

1. For each gadget, matching invariance along any infinite subsequence of each of its prescribed convergent legs suffices to force equality of the two apex values of a continuous binary function.
2. Those forced apex equalities make the binary function constant on a dense set.

Apply the lemma to the edge-index set of every leg in every gadget. Both colors still provide the apex equalities, so both colors separately force all continuous binary functions to be constant. The completion supplies no obstruction: the same dense-set argument used for the full matching applies to each color. This proves splitting for the whole specified mechanism, not just for the particular parity enumeration in n-quotient.md.

The hypotheses are intentionally about a countable list of sufficient certificates. An arbitrary Polish diagram need not have such a list; no universal reduction to it has been proved.

## 2. Finite paths in place of individual edges

A slightly stronger scheduling lemma permits each witness to consist of a finite set of edges. Suppose that, for each requirement j and each accuracy k, there is a finite certificate C(j,k) subset E, and for every finite F subset E there are certificates of arbitrarily high accuracy disjoint from F. The particular certificate may be chosen adaptively; it is not fixed beforehand.

Two disjoint edge sets can each retain arbitrarily accurate certificates for every requirement. Dovetail the requests (i,j,k). At a request choose a certificate of accuracy at least k avoiding the finite union of all certificates selected so far, and put all its edges in color i. Finish the partition arbitrarily.

Therefore countable continuity arguments based on finite paths converging to required endpoint pairs remain splittable whenever the approximating paths can avoid any finite previously used edge set. This covers finite path substitutions for the individual matched edges in the preceding fan argument, provided the stated finite-avoidance condition holds.

## 3. Countably many prescribed Hindman contexts also split

Let V be the direct sum of countably many copies of F_2. For every countable family (L_j) of infinite-dimensional subspaces of V, there is a partition

    V minus {0} = A_0 disjoint union A_1

such that, for every j and i, A_i contains the entire nonzero part of an infinite-dimensional subspace M_(j,i) of L_j.

Maintain finite-dimensional subspaces W_(j,i) subset L_j, initially zero, whose nonzero elements have already received color i. At every finite stage only finitely many of these spaces have been enlarged, and their union is finite. Dovetail the requests (j,i,k), enlarging W_(j,i) at each request.

Let N exceed every coordinate appearing in any vector colored so far. Since L_j is infinite-dimensional and the projection onto the first N coordinates is finite-dimensional, L_j contains a nonzero vector v supported entirely above N. Enlarge W_(j,i) to W_(j,i)+span{v}. Its new vectors are precisely v+W_(j,i). Each such vector has a nonzero coordinate above N, whereas every previously colored vector is supported below N. Thus all new vectors are fresh, so they can be assigned color i without conflict.

Every request increases the dimension. The union M_(j,i) over its infinitely many enlargements is infinite-dimensional, lies in L_j, and has all its nonzero vectors of color i. Completing the partial coloring gives the required partition.

The analogous statement for countably many fixed finite-unions contexts follows by choosing each new block after all coordinates used so far, inside the corresponding prescribed block sequence. The nonempty finite unions of the selected blocks remain in that context and keep their designated color.

This shows that merely replacing each countable fan leg by a requirement to retain an infinite-dimensional subspace, or an FS-set from one of countably many prescribed block sequences, cannot make the construction unsplittable. Both colors can satisfy every such requirement simultaneously.

## 4. What an unsplittable modification must change

The original Hindman subgroup uses ALL infinite-dimensional subspaces, an uncountable family. The preceding fusion theorem does not contradict its nonsplitting theorem; it isolates the cardinal distinction precisely.

Any successful modification of the completed fan machinery must use its uncountably many completion points or another uncountable family of tests essentially. Connectedness cannot already be certified by the existing countable list of subsequence-stable apex implications, nor by replacing that list with countably many fixed finite-sums contexts. In the current completed construction, completion points are passive: constancy on the original countable dense nodes is already forced before completion. That design is exactly what permits the simultaneous split.

This is an obstruction to a construction method, not a theorem that every countable construction or every Polish source has splittable cuts. A countable presentation can encode uncountably many genuinely necessary branch conditions; the lemmas above do not eliminate that possibility.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
