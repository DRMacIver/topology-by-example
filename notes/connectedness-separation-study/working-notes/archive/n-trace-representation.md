# Polish clopen-trace representation: precise boundary

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

This note records the narrow literature check requested by the coordinator and direct mathematical deductions answering the proposed sufficiency question. No general representation theorem was located. This is not a claim that none exists. The search is stopped at this handoff. No result here is claimed new or Lean-formalized.

## 1. The primary-source results actually checked

The targeted searches concerned Boolean subalgebras of P(N) represented exactly by traces of ALL clopen subsets of a Polish space on a specified countable subset. They did not find a theorem saying that coanalyticity, or coanalyticity plus a countable pi-base, is sufficient.

Two primary-source hits were checked in full at the relevant passages:

* Nikolay Bazhenov, Matthew Harrison-Trainor and Alexander Melnikov, *Computable Stone spaces*, section 3, Propositions 3.2 and 3.3. These concern presentations of COUNTABLE Boolean algebras and their COMPACT Stone spaces. They do not address an uncountable coanalytic subalgebra of P(N) or closed-discrete clopen transversals. Author-hosted paper: https://homepages.ecs.vuw.ac.nz/~melnikal/Computable_Stone_Spaces.pdf .
* Ilijas Farah and Paul McKenney, *Homeomorphisms of Cech–Stone remainders: the zero-dimensional case*, section 2, p.2. For locally compact zero-dimensional Polish X they identify Clop(X) with a countable product of countable clopen algebras of compact-open pieces and give this algebra a Polish metric. This is a useful special case, not a representation theorem for arbitrary definable Boolean algebras. Author-hosted paper: https://www.math.cmu.edu/users/math/math/pmckenne/research/preprints/remainders.pdf .

In the latter setting, restriction to a countable clopen-hitting subset is continuous and injective for the indicated Polish algebra topology. Thus its trace image is Borel by the injective-image theorem. This last sentence is a direct deduction, not a further theorem quoted from that paper.

## 2. Coanalyticity is insufficient, even with several extra algebraic properties

Let A be the Boolean algebra on Q consisting of finite unions of half-open intervals

    [a,b) intersect Q,

where endpoints are arbitrary extended real numbers and empty or unbounded intervals are allowed. This algebra is uncountable, atomless, has no nonempty finite member, separates the rational points, and has a countable pi-base consisting of half-open intervals with rational endpoints.

It is Borel as a subset of 2^Q; in fact it is Pi^0_3. To see this, the sets which are unions of at most k convex subsets of Q form a closed set in 2^Q: failure is witnessed by a finite alternating sequence of rational points. The union over k is therefore F_sigma. Within that family, the chosen half-open endpoint convention is exactly the right-local-constancy condition

    for every q in Q there is r in Q, r>q,
    such that chi(t)=chi(q) for all rational t in [q,r).

For fixed q,r the condition is closed in 2^Q, so the displayed condition is Pi^0_3. Its intersection with the F_sigma finite-convexity condition is Pi^0_3. A nonempty member contains an interval [q,r) with q<r, proving both absence of finite members and atomlessness.

Nevertheless A cannot be the full clopen trace algebra on any subset D meeting every nonempty clopen of ANY second-countable space Z, even without completeness, metrizability or total disconnectedness.

The coordinator and P3 already proved the following clopen-partition dichotomy: if a second-countable space has uncountably many clopen subsets, it has a countably infinite partition into nonempty clopen subsets. For completeness, if no such partition exists, every countable clopen cover has a finite subcover. Lindelofness extends this to all clopen covers. A countable family of clopens separates exactly the pairs separated by any clopen, by Lindelofness in the square. The corresponding evaluation image in 2^N is compact by the clopen-cover property. The image of every clopen and of its complement is compact by the same property, hence clopen. This injects the whole clopen algebra into that of a compact metrizable space, making it countable, a contradiction.

If A were the trace algebra under consideration, the trace map would be injective: the symmetric difference of distinct clopens is nonempty and must meet D. The dichotomy would therefore give a partition (A_n) of Q into infinitely many nonempty members of A such that EVERY actual union of subfamilies of this partition lies in A.

Choose x_n in A_n. An infinite subsequence of these distinct real numbers is strictly monotone. Color its successive indices alternately, and take the union of the corresponding partition cells of one color, assigning other indices arbitrarily. Along the monotone subsequence its membership alternates infinitely often. Such a set is not a finite union of convex subsets of Q, contradicting membership in A.

Thus even Borel definability, atomlessness, the absence of finite nonzero elements, separation of labels, and a countable pi-base together are insufficient. This is a direct application of the already checked clopen-partition dichotomy, not a theorem attributed to the literature search.

## 3. Exact dense-port criterion for arbitrary Polish completions

Let A be a Boolean subalgebra of P(N), with distinct labels required. The following are equivalent:

1. There is a Polish space P and an injective dense sequence (d_n) whose full clopen trace algebra is exactly A.
2. There is a metric rho on N such that

       A = {a subset N : every rho-Cauchy sequence is eventually
                        constant under its membership function chi_a}.

For 1 implies 2, restrict a compatible complete metric of P to the dense labelled subset. Every Cauchy sequence converges in P, and a continuous binary function is eventually constant on it.

Conversely, complete (N,rho). This gives a Polish space with the natural labelled dense subset. A binary function on N extends continuously to the completion exactly when every Cauchy sequence is eventually monochromatic. Indeed, if every neighborhood of a completion point contained both colors, one could choose an alternating Cauchy sequence converging to that point. Otherwise some neighborhood is monochromatic, defining the unique extension locally and proving its continuity. The extendible binary functions are exactly the characteristic functions of clopens.

This is an exact structural criterion; it is not a bare definability criterion. A candidate algebra needs ONE metric whose entire Cauchy-sequence family gives precisely its elements. Different metrics inducing the same topology on the countable labelled set can have different completions and different extendible clopen traces.

The criterion implies coanalyticity of every dense-port trace algebra: failure is witnessed by a Cauchy sequence with infinitely many points of each color, an analytic condition in the code of a subset of N. It does not imply that every coanalytic Boolean algebra has the criterion; section 2 disproves that.

## 4. A partition-tree form for zero-dimensional Polish completions

For zero-dimensional Polish P one can choose a compatible complete ultrametric. Equivalently one can use a pruned countable tree of nonempty cells C_s subset N, whose children partition each cell, whose levels separate the labels, and such that every infinite branch is retained in the completion. The resulting labelled paths are dense in the closed path space of the tree.

The exact trace algebra is

    A = {a subset N : every infinite branch eventually enters a cell
                        contained in a or contained in N minus a}.

Equivalently the subtree of cells meeting BOTH a and its complement is well-founded.

In the forward direction, take refining countable clopen partitions of arbitrarily small ultrametric mesh. Completeness ensures each branch is realized, because its nested nonempty closed cells have diameters tending to zero. Intersect the cells with the dense labelled set. In the reverse direction, the path space of the pruned countable tree is zero-dimensional Polish; the eventual monochromatic-cell condition is exactly continuity of the binary extension at each branch.

Thus a single partition tree with the indicated well-foundedness test is a sufficient and necessary presentation for zero-dimensional dense-port realizations. Total disconnectedness alone does not permit replacing a metric by an ultrametric; this version is specifically zero-dimensional.

## 5. Closed discrete ports are a different requirement

Without total disconnectedness of the realizing space, every dense-port representation can be converted to a closed-discrete clopen-transversal representation very easily. Given P and distinct dense d_n, take

    Z = P times R,     D = {(d_n,n):n in N}.

The set D is closed discrete because its heights escape to infinity. The connected vertical fibers force every clopen of Z to be U times R for a clopen U of P. Consequently D hits every nonempty clopen and its trace algebra is unchanged. This construction has connected fibers, so it is useless when the realizing space must be totally disconnected.

Conversely, density should not be silently substituted for the clopen-transversal property. In a Polish Z with a countable clopen-hitting D which is not dense, coding all clopens on an auxiliary countable dense set and restricting to D involves a projection. Injectivity of restriction on clopens does not by itself justify calling that image coanalytic. The direct Cauchy-sequence criterion of section 3 applies to dense ports, not automatically to closed-discrete ones.

In a zero-dimensional space, a clopen-hitting subset is automatically dense. If it is also closed discrete, it equals the entire space, whose trace algebra is P(N). Thus the partition-tree criterion by itself cannot give a nontrivial closed-discrete-port realization; such a totally disconnected realization must fail zero-dimensionality.

There is an elementary additional obstruction in the totally disconnected case. If the trace algebra contains every singleton {n}, the corresponding clopen U_n is an atom of Clop(Z): every nonempty relatively clopen subset of U_n must have the same singleton trace and hence equal U_n. Therefore U_n is connected, and total disconnectedness forces U_n={d_n}. All d_n are isolated. If D is also closed, it is clopen, and the transversal property forces Z=D. Its trace algebra is then all of P(N).

For example, the finite/cofinite algebra has a dense-port realization by the convergent-sequence compactum, but no closed-discrete clopen-transversal realization in a totally disconnected space. It does have a general Polish realization with closed-discrete ports by the product construction above. This cleanly distinguishes the three notions.

## 6. Consequence for the CH Boolean-lift route

The new abstract CH Boolean lift still needs a topological representation substantially stronger than coanalyticity or a countable pi-base. The search found no ready-made theorem supplying it. The exact dense-port completion and partition-tree criteria above specify concrete sufficient structures that could be built into the recursion. For a totally disconnected closed-discrete-port realization, an additional geometric construction such as the already checked upper-strip model is required; the product trick cannot provide it.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
