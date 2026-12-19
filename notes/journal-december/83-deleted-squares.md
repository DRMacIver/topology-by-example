# Journal 83. Deleted squares, proof notebook

Original solution credit Evgenii Pavlov (ep599), GPT-6, PR 1130,
all four data/open-problems/solutions/{0439,0827,3184,2716} and six Lean originals
in OpenProblems/Resolved (PsiCompact, PsiFrechet, SeparatedMad, FrechetFamily,
PuncturedMad, FrechetDeletedSquare). Supporting Mycielski proof in
Spaces/BiconnectedGroups/Example 295–558 written under Deklan Webster (deklanw)
by Codex (version absent in disclosure). New proofs, extraction and manuscript
GPT-6 under David R. MacIver. No human authored paper.

## Literature before drafting

* Verified primary source via DOI 10.82665/qagt.41.2_75, J-STAGE published PDF
  QAGT 41 (2023) pp.75–133, §7 Theorems 7.8–10 p.119, Examples 7.11–12 and
  Problems 75–78 p.120. The latter concerns the ordered case, outside our scope.
  Catalogue p.46 = relative page. TBE-OP-2716 is a restriction of Problem 76,
  as in Pavlov's award note. The catalogue's Question 8 attribution is unreliable
  (in the actual paper Problem 8 concerns a function space). No claim he published
  the extra problem separately. Use this verified locator in the paper.
* zbMATH Open search "functionally countable" (47 records), "C_p-theory in 2022",
  "almost disjoint" AND "Fréchet-Urysohn", "finite-to-one" AND "Fréchet-Urysohn",
  ti:"generalized Mrówka spaces", ti:"small diagonal", ti:"Independent sets"
  au:"Mycielski". Reviews Zbl 1499.54137 (Tkachuk 2021, compact Corson
  countability, consistent separable and ZFC sigma-compact examples), 1538.54091
  (LOTS), 1424.54071, 1561.54005, 1577.54016 (related FC work), 1444.54003
  (Xuan, Song, Shi on diagonals of generalized Mrówka spaces), 0849.54004
  (Franklin compacta and ultrafilters), metadata 0124.01301 (Mycielski
  Fund. Math. 55, 139–147, 1964, DOI 10.4064/fm-55-2-139-147). Mycielski's
  special case is proved directly with nested pairs of small balls in paper.
* OpenAlex searches "functionally countable" with "diagonal", "deleted square",
  "compact", "Tkachuk", "square", "nonmetrizable", "Fréchet-Urysohn",
  "matching", "almost disjoint", additional searches on finite-to-one maps
  and AD spaces, forward citations to survey and Tkachuk 2021 and LOTS papers.
  Crossref bibliographic search "functionally countable diagonal Tkachuk compact".
  Checked arXiv text of 2211.14408 (Gutiérrez-Domínguez and Hernández-Gutiérrez
  on LOTS), 2403.15552 and 2603.02018 (Hernández-Gutiérrez and Spadaro on
  products and exponential separability). Did not find the particular examples
  or equivalence in these searches. No priority inference. Raw results in
  work/curves/deleted-{zbl,zbx,zbm,oa,oax,oam,cites,cross,arx,survey}-*.
  Searches incomplete, including metadata-only checks, some empty results
  and missing licenses. No imported quotes.

## Informal proof before formalization

X Hausdorff, D uncountable, j:D→X dense injective and p outside j[D]
with cocountable neighbourhoods. Say matchings accumulate when every uncountable
family (xᵢ,yᵢ) of pairs in D, xᵢ≠yᵢ, each coordinate injective, has some
(a,b) off Δ_X every neighbourhood of which catches infinitely many (jxᵢ,jyᵢ).
If j[D] consists of isolated points this is necessary for functional countability
of X²−Δ. Indeed a violating matching is a locally finite collection of open
singletons, so any real labelling extends by zero continuously. By cardinal
comparability there is a labelling of uncountable range.

It suffices, even for maps to any Hausdorff Y with Δ_Y a Gδ. Write
Δ_Y = ∩ G_n, G_n open. Any section F(x,–), x≠p, of a continuous map
off Δ (extended arbitrarily at Δ) differs from F(x,p) at only countably many
points, by pulling back each G_n via z↦(F(x,z),F(x,p)) at p. Similarly in columns.
Fix n. Call a pair i≠k bad when (F(ji,jk),F(ji,p))∉G_n. Choose by Zorn
a maximal matching of bad pairs where for any two pairs at least one cross
entry equals the ordinary value of its row. If uncountable, continuity at an
off-diagonal accumulation point makes all values on a smaller rectangle
land in W with W×W⊆G_n. Two pairs there and a good cross give a contradiction.
The matching is countable. Its columns together with all exceptional columns of
its rows catch every bad pair, since otherwise one could add that pair. Union
over n gives a countable T, so for k outside T all original rows agree in
column jk with their value in column p wherever defined.

For x≠p,jk, density extends this to F(x,jk)=F(x,p). Pick k₀ outside T.
For all i∈T∪{k₀}, discard the countably many rows differing from row p
in column ji. Discard p and jk₀ too. Remaining rows coincide in column p
by comparison with jk₀ and then on j[D] off both forbidden entries. Density
again shows they agree everywhere both defined. Transpose for columns. This
gives a countable E outside which rows can be exchanged, and columns can
also be exchanged, as long as each entry stays off the diagonal. Two spare
points outside E suffice to replace first any row index and then any column
index. Thus (E plus the two spares)² off Δ already yields every value.

Pavlov's compacta. For almost disjoint countably infinite subsets of D use
isolated D, one tip for each member with cofinite convergence to it, p avoiding
finitely many whole blocks (member plus tip) and finitely many isolated points.
Blocks are compact clopen. This gives compact Hausdorff X, j and p as above,
nonseparable nonmetrizable with uncountable cellularity. An infinite part of
each uncountable matching in A×B for two different members suffices by
cofinite convergence. For the first family use maximal AD among countably
infinite sets of reals eventually on one side of each cut. An infinite set has
a strictly monotone sequence, so maximality gives infinite intersection with
some member. One rational cut separates infinitely many pairs, so successive
applications give distinct members. This example fails Fréchet–Urysohn
because any sequence from D tending to p has infinite range, meets a member
infinitely, yet eventually leaves the corresponding block.

For the second family take every countable sequence in the plane whose closure
contains a matching of size continuum. Each uncountable matching contains
the range of such a sequence. Remove countably many points in basis sets with
countable trace. Inside closure K of remainder, every nonempty relatively open
has uncountably many matched pairs. Inside the off-diagonal part take nested
binary families of relatively open sets in K with disjoint projections of
sibling closures for both coordinates and diameters shrinking to zero. Gives
a matching indexed by binary sequences. A countable dense sample suffices.
Order all requests by initial ordinal of their cardinal, at most continuum.
At each stage pick distinct limit coordinates from a witness matching avoiding
all earlier limits and all coordinates in the request (only finitely many
unions of sizes strictly less than continuum). Take a sequence of requested
pairs tending to these limits. Both coordinate sets are infinite and converge
cofinitely to unique labels. All sets are almost disjoint and hit the
required matchings in pairs. Label X into extended reals continuously except
at p, points by themselves, tips by limits, p by +∞. Finite fibres.
General lifting lemma of Pavlov: for compact Hausdorff X and compact Hausdorff
Fréchet–Urysohn Y, a finite-to-one function X→Y continuous off a finite set
forces X Fréchet–Urysohn. For x in closure of S choose a cluster point y of
image of S approaching x. Take closed neighbourhood U of x avoiding all
obstructions except x (exceptional points and fibre at y). Lift a sequence in
the image of S∩U converging to y. For every open V about x, the image of
U−V is compact and misses y. Hence the lifts converge to x.

### Broadening the dense-set condition

If all columns belong to T then T=D is countable. Take exceptional rows simply
by testing all columns in T. Thus D need not be uncountable, and for countable
X the support and range conclusions are immediate. For uncountable X the point
p cannot be isolated, so a countable dense set can be made to miss p. This
settles the separable case with no additional condition on matchings.

For Hausdorff Baire X and p as above isolated points are dense. Any nonempty
open set other than {p} contains a smaller nonempty countable open set (take
a point different from p and avoid a neighbourhood of p). As a nonmeagre
union of countably many closed singletons it contains an isolated point.
Apply the support theorem there when X is uncountable. In the other direction
a non-accumulating matching of isolated points obstructs functional countability
for every X. Thus the criterion for Hausdorff Baire spaces with p is exact.


### A general sampling lemma before formalization

The proof of the countable sample lemma uses only second countability for
removing countably many points and selecting a countable dense subset, and
complete metrizability for the nested closed sets argument. Thus it applies to
an arbitrary separable completely metrizable space Z in both coordinates.
The product is completely metrizable with the max metric and has a countable
base from a countable dense subset in Z and rational radii. In the closed
condensation subspace, vary either projection on every nonempty open set.
The two coincidence relations are closed nowhere dense, and Mycielski's
selection in the open complement of the diagonal gives the required
matching indexed by binary sequences. This is also the binary construction
proved in the paper, using disjoint projected metric balls. Return a
sequence in the original matching and a matching in its closure as an
ordinary public lemma independent of the request recursion.


## Credit and source refinement after checking original submissions

GitHub metadata for merged #1130 confirms Pavlov/ep599 and GPT-6 (and the
restriction to Fréchet–Urysohn of Problem 76). The original PR title is used as
a bibliography entry. The Mycielski module arrived in f9e10af9a in the
BiconnectedGroups package, identified with TBE-OP-6664 by its original
Solutions imports. The award dates it 2026-12-13 under Deklan Webster and lists
Claude Opus 5.5 / GPT-6.3 Astra. Merged #660's explicit AI disclosure, the
Mycielski source disclosure and the commit message together identify GPT-6.3
Astra as writing this proof, Claude Opus 5.5 as reviewing the earlier batches.
Thus models names GPT-6 and GPT-6.3 Astra. The later consolidation did not
supply a separate mathematical argument. This supersedes the uncertainty about
the supporting proof version in the initial literature log above.

## Detailed verification and claim map

Prefixes below are TopologyByExample.DeletedSquare. Module abbreviations
are endings after DeletedSquare, line numbers refer to the staged files.
Each statement listed in the manuscript or essay has the following proof.

* Definitions P(X), matching, (M) and support. Support.Off, HasCountableSupport
  (Support 34–40), Matching.MatchingsAccumulate (Matching 39–42) respectively.
  Index sets in (M) are arbitrary, both projections injective, equalities
  across opposite coordinates allowed. Dense set is an injection j with
  dense range, comprising points other than p. Tendsto id cocountable (𝓝 p)
  means exactly every neighbourhood of p has countable complement since
  mem_cocountable iff countable complement. Hausdorff X and Y in the support
  theorem, and a Gδ diagonal in Y. No separability assumed in either.
* Theorem 1.1, abstract and summary. Examples.example_space (80–91) gives
  the witness failing FU, Examples.frechet_example_space (96–end) the FU
  witness. Both use Space 35–42 and the pt injection on ℝ. Space.isOpen_pt
  (168) + Space.pt.inj for isolated reals. Any isolated point belongs to
  range pt by dense_pt 130 (intersect with its open singleton, same argument
  as not_separable 217). Open pairs in the deleted square use the product
  neighbourhood and the subtype argument of Criterion 76–86. Uncountability
  of reals is Mathlib.Analysis.Real.Cardinality. Nonseparability, failure of
  metrizability and cellularity bound are Space 217,228,233. Compact Hausdorff
  gives T35 and sigma compact by Mathlib instance search in the thin adapter
  PuncturedMad.not_cellularity_implication. Arbitrary target universe allowed
  by Examples.PsiCompact.deleted_square and countable_support 55–77. Both
  examples in Examples 80–end package all Type 0 Hausdorff Gδ targets at once.
  Metric specialization Support 195–end via isClosed_diagonal.isGδ, Mathlib
  Topology/GDelta/MetrizableSpace. No real-valued implication is assumed.
* Tkachuk 75/0439, 76/0827, 77/3184 and its companion variant 2716 have the
  exact original prop declarations and names in the staged adapters. First
  three use example_space through restriction to ℝ and the same proof endings
  as before, 2716 uses frechet_example_space. Public manuscript cites main
  results without a dependency on the catalogue layer. Printed questions,
  attributed Corson result, previous examples and final Remark 5.3 are
  historical, not new claims requiring additional proofs. Related question
  78/3172 remains outside our results and is not among the four solved links.
* Theorem 1.3(i), Lemma 3.1, §§3 and abstract. Matching 45 thin_values for
  Gδ singleton. Matching 60–111 cover_one forms the maximal matching by
  zorn_subset, witnesses the open product at an accumulation point, finds two
  distinct indices and rules them out by the cross condition, then obtains
  the column list. Matching 115 MatchingsAccumulate.countable_cover passes
  to the Gδ intersection. It assumes only a topology on X and on Y, arbitrary
  j, full matrix continuous at all off-diagonal entries. Support 84 from_dense
  tests equalities on D minus up to two forbidden points by uniqueness of
  limits. Support 98 common_rows includes the case T=D, exchanges rows after
  discarding p, exceptional rows on tested columns and if needed k. Support
  141 rows takes singleton sections and proves the ordinary value hypothesis
  on both types of sections. Support 160 MatchingsAccumulate.countable_support
  extends via an arbitrary diagonal, invokes rows on the function and its
  transpose, then unions the exceptional sets. Support 47
  HasCountableSupport.countable_range uses two spare indices outside the support,
  with countable X handled separately. Support 188 countable_range and 195
  countable_range_metrizable give the target statements. Essay's fixed
  positive distance means the open diagonal neighbourhood d(u,v)<ε.
* Theorem 1.3(ii). Criterion 32 labels uses cardinal comparison and a left
  inverse, 45 uncountable_range_of_locally_finite extends by zero via
  Function.extend. Criterion 73 matchingsAccumulate_of_countable_range shows
  necessity on any injective set of isolated points. 95 countable_range_iff
  assembles the version for a dense isolated set missing p. Baire 33 not_open
  excludes isolated p in uncountable X. Baire 67 dense_isolated gives
  density via not_isMeagre_of_isOpen. Baire 92 countable_support_of_baire
  combines the dense case with countable X. Baire 105 countable_range_iff_of_baire
  yields the iff. Corollary 3.2 uses Baire 46 countable_support_of_separable,
  deleting p from a countable dense set and applying the vacuous matching case,
  followed by Support 47. No Baire condition in that corollary.
* Lemma 2.1. Space 35–90 implements the AD compactification and exact
  neighbourhood conditions. Space 90 tendsto_pt, 110 tendsto_star, 120
  tendsto_id_star, 130 dense_pt, 145 compact_block and 152 CompactSpace
  instance via finite subcover. Space 168–211 for isolated points, clopen
  singletons/blocks and Hausdorffness. Examples 35–51
  PsiCompact.matchingsAccumulate converts (R) to (M) by deleting finite
  preimages using both injections. Examples 55 and 68 apply the general
  support theorem and countable range bound.
* Proposition 2.2. Cuts 34 Thin and 37 thin_subset use
  Infinite.exists_strictMono_or_strictAnti. Cuts 69–105 Good, exists_good
  and meet give Zorn and the infinite intersection property. Cuts 110
  exists_family includes that property and uses a rational cut. The Lean
  proof handles both orientations at once rather than selecting one.
  Frechet 98 not_tendsto_star and 120 not_frechet formalise the obstruction
  from maximality, with no assumption on the cardinality of the reals.
* Lemma 4.1. Frechet 32 frechet_of_finite_fibres chooses y using the cluster
  point of the image filter at x within S, exactly the common-closure
  condition in the proof. U avoids the remaining fibre and exceptional set,
  and hc restricted to U minus V makes its image closed. Corollary 4.2,
  Frechet 68 frechet uses EReal, ℝ coercion injection and injectivity on tips.
  Fibres finite by containment in the union of a singleton and two images
  of preimages of the target singleton under injections. The additional
  point maps to top, different from any finite real.
* Lemma 5.1. Limits 106–142 coord and condensation, 143 matching_sample in
  every second countable completely metrizable space. Equal-coordinate
  relations are closed nowhere dense on pairs from the closure K. The
  prescribed open subset excludes the diagonal. BiconnectedGroups.mycielski_in,
  Spaces/BiconnectedGroups/Example 295–558, supplies a matching indexed by
  infinite binary sequences avoiding both coincidences. The paper gives the
  direct binary-ball proof of the special case, using disjoint projections
  at sibling nodes and shrinking diameters. The formal proof uses the full
  theorem with two binary relations. The countable sample is the sequence
  selected from a countable dense subset in Limits 204–217. No claim about
  the sample's own cardinality beyond countability, no definability of the
  matching, no regularity assumption on the continuum.
* Proposition 5.2. Limits Rich 115 and Request/Index 220, index_small 224
  for the bound, fresh_limit 231 for both forbidden sets, point and point_spec
  278 for well-founded recursion, frechet_sequences 291 for both infinite
  ranges, distinct limit functions and the universal matching requirement.
  Limits cofinite_range 37, finite_meet 44 and assemble 58 build the AD
  family. exists_frechet_family 340 packages (R), infinite countable members,
  almost disjointness and label hypothesis. Combine with Lemma 2.1, support
  theorem and Corollary 4.2 as in Examples 96. No assumption of CH.
* Article and public pages. Opening open pairs use Criterion 76–86. Table
  argument uses Matching 45,60,115 and Support 141,160. Qualitative statements
  about the first and second constructions follow Proposition 2.2, Lemma 5.1,
  Proposition 5.2 and the label criterion. The 14 general theorem pages
  each use the named public declaration in their front matter. Cross-links
  are to the factored lemmas above. They do not add discovery clauses.

## Integration and independent review

The reviewer matched the two examples, the extension to Hausdorff targets with a Gδ diagonal and the Baire criterion to all 38 public declarations and 14 companion pages. Clarified distinctness in the crossing condition, the common open domain and its closed equalizer, and the role of forbidden limits. Corrected the source attribution of 2716 to the Fréchet–Urysohn restriction of Tkachuk's Problem 76 without changing the formal question or its award. The nine main modules include the full arguments. The two applications in PuncturedMad and FrechetDeletedSquare retain the four problem declarations.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
