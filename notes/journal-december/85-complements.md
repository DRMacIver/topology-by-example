# Complementary T₁ topologies

## Search and credit

Read Evgenii Pavlov's four original Watson modules, his awards 0623 and 2124 and the catalogue versions of Watson's Problem 1(1) in Pearl (p. 102) and the Steprāns–Watson Problem 95 in Watson's Wishes (p. 64). All were contributed as proofs directed by Pavlov with GPT-6 in PR #1134. The linked matrix and cardinality results come from the main library. Consulted the earlier discussion of weak P-points in Journal 52.

Searched zbMATH Open for complementary topologies, Watson with complementary, complementary under 54A10 and weak P-points. Crossref bibliographic queries for Steprāns–Watson and Błaszczyk–Tkachenko agree with the journal records. Relevant items include Anderson (Zbl 0214.49404), Steprāns and Watson (0831.54001, DOI 10.1090/S0002-9939-1995-1301530-9), Błaszczyk and Tkachenko (1373.54001), Kunen (0435.54021) and van Mill (0496.54022). Checked the summary of 0831.54001. Direct access to the AMS PDF was denied and OpenAlex rate-limited the further queries, so the records do not establish priority.

## Informal proofs before formalisation

Let X have infinite cardinality κ. In a family with pairwise discrete joins and exactly the cofinite common opens, each member has a nonempty open with infinite complement except possibly a single member. Two exceptions would have join at most cofinite, not discrete. Distinct chosen opens are forced by the common-open condition. This bounds the size by 2^κ.

Here is a second bound, useful on much larger sets. Embed the naturals into X with proper range D. At most one member can have D closed since its complement is nonempty and not cofinite. For all other members choose a point outside D in the closure of D. Record this point together with the collection of traces of its neighbourhoods on the enumerated D. A collision would allow us to take neighbourhoods in two topologies at that same point with intersection the singleton. The traces of both neighbourhoods would be traces of neighbourhoods in the first topology, hence have nonempty intersection. This contradicts disjointness of the traces. Assign the exceptional member a point in D. There are at most κ times 2^𝔠 records, so for κ at most 2^𝔠 the upper bound is 2^𝔠.

Pavlov's construction extends to X whenever κ^ℵ₀ = κ and κ ≤ 2^𝔠. Keep the index set P(ℝ), so the index does not depend on X. Use each countably infinite subset of X as a block label, each finite test and trace on the reals, and one spare parameter from X. There are at most κ codes, and each prescribed finite Boolean cell avoiding one index has uncountably many representatives in every block. The number of index and label pairs is at most 2^𝔠. Thus weak P-points can be chosen on X with their prescribed supports by the same recursion. Separate two countable families of them on the closure of a point under the support operation. Opposite cells then give singleton intersections. A common nonempty open omitting a countably infinite set d contains, by a cell test, a point labelled d. At this point the other topology forces the open set to meet d. These are the arguments of the original solution with only the cardinal bounds on the codes and the assignments changed.

## An elementary lower bound for every infinite cardinal

The bibliographic records and Problem 95 give Anderson's lower bound of κ on κ. Here is a tree proof to supply that bound internally, including at singular cardinals. In combination with the neighbourhood trace theorem it settles the entire interval κ ≥ 2^𝔠.

Let I be infinite of size κ. Use as ground set the tree of finite words in I × I × ℕ, of cardinality κ. Write words in reverse, adding children at the front. A child (i,j,n)x has direction i and colour j. The root has no colour. The topology for i requires, at each x in an open U, all but finitely many children of direction i and colour other than i to be in U. At a point of colour i it also requires all but finitely many points outside the subtree rooted there whose colour is not i (including the uncoloured root when outside). These requirements are preserved by unions and finite intersections and hold for cofinite sets.

At x take x itself and all points of colour different from i in subtrees through a child of direction i. If x has colour i also add every point of colour different from i outside its subtree. This is open. Indeed, the only point of colour i it can contain is x. Children of points in the selected subtrees stay within them. A child of a point outside the whole subtree could enter it only at x itself. For two directions i,j at most one neighbourhood includes points outside the subtree and the different first directions give disjoint parts inside except for x. Hence their join is discrete.

If U is nonempty and common, let x lie in it. There are two distinct children of x of direction j and colour i in U, since only a finite error is allowed on the infinitely many possible last coordinates. Outside each of the two disjoint subtrees all but finitely many points of colour different from i are in U. Thus U misses only finitely many points of colour different from i. Interchange i and j to conclude. Restriction and transport along bijections prove the lower bound on every infinite X, so we get an exact spectrum also for κ ≥ 2^𝔠 with no exponent assumption.

## Original problem statements and stronger construction

Verified the actual texts. The public copy of Watson's Wishes places Chapter 4 Problems 95 and 96 (global 163 and 164) on the printed p. 66. Problem 95 explicitly includes 2^κ and the case κ = 𝔠. In Pearl's arXiv edition math/0312456 the corresponding Problem 1 is on printed pp. 96–97. On p. 97 Watson reports the existing upper bound κ for κ ≥ 2^𝔠, the countable case and the two results about ω₁, crediting Steprāns and Watson [68]. He credits Anderson for the related construction in the full lattice, and records the T₁ lower bound from Steprāns and Watson. The 1990 text credits Anderson also in the T₁ case. The paper cites both. The two catalogue locators use different pagination. Neither award changes.

The family of size 2^𝔠 built from blocks is hyperconnected in every coordinate. Indeed, the cells for two nonempty opens of the same topology contain the cell for the union of their finite test sets, except for countable errors. This leaves a point of any one prescribed label in the intersection. Thus the Hausdorff variant (Watson 1(2)) needs a different construction.

## Claim map

- Theorem 1.1(i) and §2, including both codes and their exceptional cases, are pair_nhds, Complementary.power_bound, trace_ne and Complementary.trace_bound in WatsonBounds. The order in Lean is reversed from inclusion of opens. In the infinite case the two equations imply injectivity, exactly as in successor_of_continuum in the solution adapter.
- Theorem 1.1(ii) and §3 use WatsonTree. The colour predicate is marked, the local condition is demand, the cone neighbourhoods are region and open_region. Sibling subtrees and the joint topology are siblings and apart. The two cofinite calculations are few and common. The construction on arbitrary infinite sets uses transfer via a bijection and anderson. The count of words is Cardinal.mk_list_eq_mk.
- Lemma 4.1 uses WatsonWeak.weak_projection (namespace Watson), wrapping ZeroSetFSpace.project in LeafBundle022. Its row filter is the sum of cofinite row filters over v. Columns and finite prefixes are the LinkedMatrix results of SparseTwin008, lifted to rowEntry in TinyBundle006. Independence under extensions, limits and one decreasing sequence is proved in SparseTwin023 (Independent.reject, iInf, adjoin_okaySets, handleSequence, okaySets_finite_error). Programme.result_handles and available_nonempty supply the stage and cardinal estimates. TinyBundle006 schedules sequences, replaces each with initial intersections and obtains the OK property, invariant under bijection. Its use on the complement of each finite initial segment of the excluded family is IsOKPoint.isWeakPPoint in TinyBundle023. The printed filter version takes basic neighbourhoods of the weak point in those complements, as in IsOKUltrafilter.isOKPoint.
- Lemma 4.2 uses TinyBundle031 UltrafilterCardinalities.stoneCech, Mathlib Order/Filter/Ultrafilter/Cardinality interPair and mk_ultrafilter_of_infinite, Watson.many and push_weak, enough, choose_weak, plus SparseTwin023 NovakRecursion.points_spec and points_injective. Lemma 4.3 uses Watson.exists_split. The iteration in Proposition 5.3 uses Watson.split_at. The single-point deletion is legitimate because Weak implies Free.
- Lemma 5.1 uses WatsonBlocks.exists_blocks, including the spare parameter and the coding of countable sets. Theorem 1.1(iii), both propositions of §5 and the two tests for a topology are in WatsonTopology. Its space, t_one, open_side, common_open, joint_discrete and hyperconnected_family give the proofs and the stated hyperconnectedness. The closing question is Steprāns and Watson's recorded 1048, with no solution asserted. No topology on an infinite set can be both Hausdorff and hyperconnected, directly by the definitions.
- Corollary 1.2, the abstract and essay use Watson.large_spectrum, spectrum, countable_power_spectrum, real_spectrum and powerset_spectrum. The application to the reals has the stated index set in complementary_family. Both problem statements are proved in OpenProblems.Resolved.WatsonTopology at more_than_continuum and successor_width. The annotations credit the human directors for their respective proofs. The linked filters, countable matrix, point implication, cardinality and recursion headers record an OpenAI model directed by MacIver, without a verified version.

### Public theorem pages

- weak-p-point-projection
- weak-p-point-cardinality
- weak-p-point-injection
- weak-p-point-support
- weak-p-point-assignment
- weak-p-point-separation
- weak-p-point-carrier
- discrete-join-neighbourhoods
- discrete-join-traces
- complementary-topologies-power
- complementary-topologies-traces
- complementary-topologies-tree
- complementary-topologies-large-sets
- complementary-topologies-blocks
- complementary-topologies-hyperconnected
- complementary-topologies-spectrum
- complementary-topologies-reals
- complementary-topologies-power-sets

## Independent review

All 48 declarations and 18 companion pages passed the claim check. The independent reader checked the manuscript, source texts, seven main modules and adapter. Clarified the existential neighbourhood choice, the positive cardinality of finite intersections in the projection argument, the use of distinct indices, and the precise Hausdorff question. Scoped builds and lint passed for the promoted modules, and the revised draft compiled cleanly.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
