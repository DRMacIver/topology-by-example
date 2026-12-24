# Mining minimal gaps across 313 properties

Run on 8b73cf96a, query KB 3ab54a95f1fae125. This is an exploratory screen. No new Lean verification, systematic literature search or claim of novelty. A successful recipe means the engine reports the requested signs under ZFC. Every remaining candidate needs mathematical review.

## Sampling

I used the pair audit's unconditional spaces, solved existence profiles, supplemental clauses, CH case splits and unconditional study recipes. Closing 20,248 profiles under 28,136 clauses gave 19,894 distinct profiles (including conditions). A second pass with a reduced clause basis gave the same count. The universe includes empty spaces. A gap requires an actual profile covering each one-literal deletion, and none covering the full question. The omitted literal can be unknown on that profile. Different deletion witnesses need not come from different construction families.

The C++ search tests all signed pairs and triples. For each arity k from four through eight it draws 5,000,000 uniform signed sets with replacement, using mt19937 seeded by 241226+k and rejecting repeated coordinates within a draw. I deduplicated sets, tested SAT, excluded exact matches from the query KB's problem facts and the catalogue's extractable generated rows, shuffled within arity (Python seed 20261224) and took up to 200. The catalogue check is incomplete for problems with other formulations. A separate Python bitset test checked 100,000 random pairs and 100,000 random triples against enumeration and up to 1,000 reported gaps per arity. I rechecked every sampled question for minimality before querying.

| Signs | Distinct minimal gaps before SAT | SAT-compatible after exact-match exclusions | Queried | Unlinked unknown after normal query | After additional recipes and deeper queries | After targeted recipes |
|---|---:|---:|---:|---:|---:|---:|
|2|8407|189|189|15|1|0|
|3|1146949|448510|200|116|106|105|
|4|46114|34721|200|98|86|83|
|5|10253|9772|200|78|49|42|
|6|1808|1797|200|72|27|21|
|7|246|246|200|66|14|11|
|8|29|29|29|12|0|0|

The two initial columns for sizes 4 to 8 are counts in the draws only. These are neither logical equivalence classes nor estimates of independent research problems.

## Screening

I ran every existential query with the normal depth-2 search, one displayed witness, a three-second timeout and axiom sweep. I excluded yes, independence, conditional answers and any impact links. No unknown was retained on timeout. I also used the engine's batch recipe evaluator for 391,546 cases (2,858 unconditional spaces, unary operations and repeated-argument operations with Lean support and transfer rules) and 225,000 random binary recipes (sum, product and wedge, seed 20261224). I retried all 305 remaining questions at depth 4 with 4096 nodes, 1500 candidates, 12000 prover nodes and eight seconds. Both searches are bounded.

Within those 305 I compared each conjunction's full SAT consequences with every other question. I dropped logically stronger questions and duplicate closures, leaving 295. I greedily chose 100 favouring large minimum deletion support, limiting each property to three appearances and each unsigned pair to one. I paired named near-witnesses across different deletions, testing sums, products, wedges and pointwise function spaces. This step sampled up to twelve operands per deletion for the 100 and six elsewhere (seed 617). Thus the final search effort varies by question. The counts in the last column precede overlap filtering and informal review. The CSV gives one example per deletion, in query order, with the number of supporting baseline profiles. IDs in the selection column refer to the initial 100.

## Informal eliminations

I looked for short constructions among the 100. This was a quick, selective pass. I did not give the survivors equal-time attacks. These arguments are separate from the verified corpus.

* **5.** Choose a non-K-analytic subset A of the unit interval. There are at most continuum many K-analytic subsets, since a compact-valued upper semicontinuous representation has closed graph in Baire space times the interval and its projection determines A. Take the planar cone of segments from the origin to (a,1) for a in A. It contracts radially. It cannot be K-analytic since the base is closed and one can intersect the compact values with that closed set. It is second countable and metrizable, hence strongly paracompact. Explicitly, for a countable subcover take increasing finite unions U_n and increasing closed exhaustions F_n inside U_n whose interiors cover (use distance to the complement with threshold 1/n). The layers U_n minus F_(n-2), split by the first n members of the cover, give a star-finite refinement.
* **21 and 42.** Take the union of the coordinate unit intervals in the product cube with 2^continuum coordinates. This is closed (at most one coordinate is nonzero) and lies in c_0. It is compact Hausdorff, Eberlein, of the required cardinality and contractible by scaling. At zero it has a basis of star-shaped neighbourhoods, elsewhere an interval basis. Zero is not a G-delta because countably many basic neighbourhoods involve only countably many coordinates. For weak infinite dimensionality, given a sequence of disjoint closed pairs, separate the first pair by a continuous real function and use a level strictly between zero and one different from the value at the origin. The resulting compact partition misses zero and so meets only finitely many arms. On those arms separate the second pair by a piecewise linear function with finitely many breakpoints (approximate a separator with error below 1/4), then extend to the whole star by its central value on all remaining arms. To respect the second pair on the other arms, start with a global separator and modify it only on the finitely many arms, preserving the central value. A middle level avoiding vertex values meets the first partition in finitely many points. Choose the third separating level to miss all of these. Subsequent partitions are arbitrary.
* **22.** Double the limit of a convergent sequence, giving each limit the usual cofinite tails. Each point has an orderable neighbourhood, the second derivative is empty, and the two limits cannot be separated.
* **27.** Take the sum of a two-sphere and the plane with doubled origin. Both summands are locally Euclidean of dimension two. The sphere supplies nontrivial second homotopy. The doubled plane is T1 and non-Hausdorff, impossible for a pseudometric space.
* **33.** Sum the Hawaiian earring and the ordinal interval [0,ω₁]. The metric and ordered summands are monotonically normal. Arbitrarily small circles retract from the earring, preventing semilocal simple connectivity. The ordinal summand has uncountable tightness at its endpoint, whereas symmetric distances give countable tightness (iterate adjoining limits of sequences at distance tending to zero up to the first uncountable ordinal, each point using countably many original points).
* **50.** Double the origin of the line. The two ordinary line charts intersect in two contractible components, so Mayer–Vietoris gives one copy of the integers in degrees zero and one and zero above. The two nonseparable origins form an orbit which is not open.
* **52.** Add a countable dense subset of the boundary circle to the open unit disc. Strict convexity of the disc makes the resulting set convex, giving a pointed straight-line contraction at every point. The added set is closed in the space and has no isolated points, hence is not Baire. A completely metrizable space cannot have such a closed subspace, ruling out Čech completeness here.
* **70.** An uncountable product of unit intervals is Hausdorff, has closed retracts and admits straight-line pointed contractions. Zero is not a G-delta. Every continuous self-map has a fixed point by applying Brouwer to each finite projection with other coordinates fixed at zero and using compactness for the resulting closed coordinate equations.
* **71.** Remove an open coordinate ball with collared boundary from the Poincaré homology three-sphere. The homology of the pair is that of a three-ball relative to its boundary, and the fundamental class maps to a generator, giving acyclicity of the complement. Van Kampen leaves the nontrivial binary icosahedral fundamental group unchanged. The resulting manifold has boundary. The similarly named project directory for a finite complex should not be used as a manifold certificate.

## Interpretation

The 81 shortlisted queries are ready for further attacks. The star example shows that disjoint property sets can hide identical witnesses. The yield of exceptionally difficult, mathematically independent problems is unmeasured. Prioritise triples and quadruples in a timed solver trial, with construction families held out across trials.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
