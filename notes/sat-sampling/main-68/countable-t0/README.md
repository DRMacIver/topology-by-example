# Countable T₀ spaces on the 68 main properties

This experiment uses the [main-property audit](../README.md) with two signs
fixed. The empty space and finite T₀ spaces are included. At `2d0effc9b`
the unconditional theory admits 22,146 different main rows. The original
16 December DIMACS file gives 22,999 with the same restrictions. Its
11,175,899 total was for all spaces. The main list now uses injective paths
in the two former arc coordinates.

## One obstruction

Exactly 4,601 of the 22,146 rows require a metacompact, limit point compact
space that fails compactness. All are impossible. The argument factors
through two results.

* [A countable submetacompact T₀ space is a D-space](../../../../content/theorems/countable-t0-submetacompact-implies-van-douwen-d-space.md).
  Each singleton closure is compact, hence contains a closed point.
  Given a neighbourhood assignment, enumerate the space and choose a
  closed point below each term unless that closed point is already covered.
  Each selected neighbourhood meets only finitely many selected points.
* [A limit point compact D-space is compact](../../../../content/theorems/van-douwen-d-space-limit-point-compact-implies-compact.md).
  Choose neighbourhoods from the cover. The closed discrete kernel must
  be finite.

The second implication uses no separation or cardinality assumption.
Adding both implications at `971f7a664` leaves 17,545 rows. Their difference
from the original projection is exactly the obstruction above. The count is
a SAT calculation on Lean-checked inputs.

## Constructions

* The [finite support extension](../../../../content/theorems/finite-support-extension-discrete.md)
  of the discrete naturals is countable, semiregular, Alexandrov and T₀.
  It is ultraconnected and anticompact but infinite, so metacompactness
  would contradict the obstruction above. This single space fills both
  initial pair gaps, with failure of metacompactness and of countable
  metacompactness.
* In the [binary prefix tree](../../../../content/spaces/binary-prefix/index.md),
  branching makes the basic cones regular open. The tree is locally
  connected and meagre with no isolated points. Before adding it the
  conjunction of local connectedness, semiregularity and failure of
  scatteredness occurred in 2,967 candidates. Realising this triple
  alone does not settle all those rows.
* The product of the [rigid tree layer](../../../../content/spaces/rigid-tree-layer/index.md)
  and [Appert space](../../../../content/spaces/appert-space/index.md)
  is a meagre regular anticompact space which fails extreme disconnectedness.
  The first factor gives meagreness and the second gives the failure of
  extreme disconnectedness. This completes the regular part of the search.
* The [Khalimsky fan](../../../../content/spaces/khalimsky-fan/index.md)
  has a [regular open basis](../../../../content/spaces/khalimsky-fan/semiregular.md)
  and [no compact neighbourhood of the apex](../../../../content/spaces/khalimsky-fan/weakly-locally-compact.md).
  Its partial profile removed twelve minimal triple gaps from the search
  without increasing the number of complete rows.

## Coverage at `b885b5d1d`

Run `uv run tools/countable_t0.py` at the repository root. The inventory
`work/countable-t0/rows.csv` gives the 68 signs of every surviving row.
A blank recipe means no complete witness was found. The recipe leaves
can include unconditional existence theorems identified by problem ID.
The file `work/countable-t0/gaps.csv` ranks minimal unwitnessed conjunctions
of up to three signs by the number of unresolved rows containing them.

| Stage | Distinct complete rows witnessed |
| --- | ---: |
| Original pair-audit pool at `2d0effc9b` | 307 |
| Updated pool before search | 310 |
| Bounded study closure, unary operations and selected products | 705 |
| Finite sums | 3,572 |
| Open and closed extensions of the selected sums | 3,694 |

All 307 original rows remain witnessed. Of 21,839 originally unwitnessed
rows, the implications exclude 4,601 and the search supplies 3,387 more
witnesses. This leaves **13,851** unresolved. The distinction matters for
measuring progress. An example obtained by a recipe may have been
constructible from the original library all along.

| Restriction | Candidates | Witnessed |
| --- | ---: | ---: |
| Regular | 24 | 24 |
| Metrizable | 9 | 9 |
| Hausdorff | 450 | 121 |
| T₁ | 3,394 | 677 |
| Connected | 6,103 | 457 |
| Disconnected | 11,442 | 3,237 |

These restrictions overlap. Finite sums account for most of the gain
and cannot by themselves solve the connected cases.

## Initial candidates at `b885b5d1d`

All consistent pairs have witnesses in this pool. There are 605 minimal
triple gaps hitting 9,785 unresolved rows between them. The following
questions all assume countability and T₀. Counts overlap.

| Question | Rows |
| --- | ---: |
| Does semiregularity together with local connectedness imply local path connectedness? | 2,276 |
| Must such a space be Fréchet–Urysohn? | 1,976 |
| Must it be coherent? | 1,587 |
| Does semiregularity together with local compactness imply first countability? | 1,158 |
| Does local connectedness together with scatteredness imply local path connectedness? | 1,146 |

The first question cannot be refuted by an Alexandrov space, since
least open neighbourhoods are path connected. The binary tree and the
Khalimsky fan both have local paths. For the fourth question the fan
fails even weak local compactness. First countability, second countability
and a σ-locally finite base are equivalent here, so the three equal counts
for this question in the gap file describe the same rows. These are search
leads only. Their literature status has not been checked.

## Finite faces at `7c4a1f3f7`

The [ultrafilter space of finite faces](../../../../content/spaces/ultrafilter-faces/index.md)
answers the first, second and fifth questions negatively. The vertices
detect regular openness and the two-element faces force connectedness
in each basic neighbourhood. The added point lies in the closure of the
faces but is inaccessible by sequences of faces. Thus the space fails
sequentiality and hence the Fréchet–Urysohn property. The faces have
clopen inverse image under every path, so the space is connected but
fails path connectedness and therefore local path connectedness.
Choosing a face of least size in any subspace containing one proves
scatteredness.

All 68 signs follow from the nine recorded properties. Running the same
search gave 311 complete rows initially, 708 after bounded closure and
partners, 3,631 after sums and **3,754** after extensions. All previous
witnessed rows remain covered. Each of the 60 additional rows has a
recipe using the new space. Three are connected. Of the 2,276 candidates
containing the highest-ranked triple, 13 now have complete witnesses,
including one connected example.

This leaves 13,791 of 17,545 rows unresolved. Four minimal triple gaps
disappeared, corresponding to the three questions above and the failure
of sequentiality with semiregularity and local connectedness. The 601
remaining gaps cover 8,522 unresolved rows. The largest asks for a
locally connected semiregular space failing coherence (1,587 candidates).

## Obstruction pass at `2af8d9383`

The inventory at `9419b83ea` had 218 minimal missing triples supported by
more than 100 rows. Grouping by the exact set of supporting main rows
gave 81 groups. The search prioritised short proofs and set aside cases
where an example looked plausible. All the implications below hold
without the ambient T₀ assumption.

The counts are successive differences, in the order shown. For each
step add the indicated rule to the previous SAT theory and project again
onto the 68 main properties with countability and T₀ fixed.

| Added implication | Further rows excluded | Remaining |
| --- | ---: | ---: |
| Starting theory |  | 17,545 |
| [Countable completely normal locally compact spaces are first countable](../../../../content/theorems/countable-completely-normal-locally-compact-implies-first-countable.md) | 320 | 17,225 |
| [Countable completely normal locally connected spaces are C-spaces](../../../../content/theorems/countable-completely-normal-locally-connected-implies-c-space.md) | 776 | 16,449 |
| [Countable totally disconnected weakly locally compact spaces are scattered](../../../../content/theorems/countable-totally-disconnected-weakly-locally-compact-implies-scattered.md) | 156 | 16,293 |
| [Countable extremally disconnected weakly locally compact spaces are locally connected](../../../../content/theorems/countable-extremally-disconnected-weakly-locally-compact-implies-locally-connected.md) | 186 | 16,107 |
| [Countable extremally disconnected pseudocompact spaces are locally connected](../../../../content/theorems/countable-extremally-disconnected-pseudocompact-implies-locally-connected.md) | 108 | 15,999 |
| [Nonempty Baire hyperconnected countable-dimensional spaces have a generic point](../../../../content/theorems/baire-hyperconnected-countable-dimensional-dense-singleton.md) | 107 | 15,892 |

The second step excludes 738 rows failing local compactness and 38
locally compact first countable rows failing local path connectedness.
The last step uses an existing proof previously recorded as a general
theorem. Making its conclusion available to deduction eliminates the
hyperconnected second-category cases failing local path connectedness.

Comparing the two inventories by the full tuple of 68 signs gives
**1,653 exclusions**. All 3,754 witnessed rows remain witnessed.
Of the original 218 triples, 29 have no surviving rows and another
16 now have at most 100. Six smaller gaps also disappeared. This leaves
12,138 unwitnessed rows, of which 6,869 meet at least one of the 566
remaining minimal triple gaps. The closure search made 30,041 evaluations
in its two bounded rounds.

Two questions worth revisiting are whether a countable locally compact
sequential T₀ space must be Fréchet–Urysohn (866 candidates for failure)
and whether a countable semiregular biconnected T₀ space must be
completely normal (342 candidates). The arguments above do not settle
these questions. Neither has been checked against the literature here.

## Sequential Noetherian example at `ea523f6b4`

The first question above has a negative answer, even for T₁ spaces in
which every subset is compact. In the [space with almost disjoint blocks
and binary branches](../../../../content/spaces/branch-mad/index.md)
the naturals are dense. Maximal almost disjointness prevents a sequence
of naturals from converging to the extra point. Attaching branches to
the blocks gives intermediate limits from which the extra point can
be reached by a second sequence. The [sequentiality proof](../../../../content/spaces/branch-mad/sequential.md)
also treats arbitrary sequentially closed subsets.

All 68 main properties follow from the six recorded facts. The same
search on 15,892 candidates gave 313 complete rows initially, 719 after
bounded closure and partners (30,018 evaluations in the two rounds),
3,891 after sums and **4,028** after extensions. All 3,754 previous rows
remain witnessed. Every one of the 274 additional recipes uses the new
space. Of the 866 candidates for the target triple, 226 now have
witnesses, including 20 connected examples. That leaves 640 candidates
for this triple and 11,864 unresolved rows overall. The 565 remaining
minimal triple gaps cover 6,375 of those rows.

## Families of examples

The second question above also has a negative answer. In the
[right attachment](../../../../content/operators/right-attachment.md)
of the rationals, the isolated tip is a dispersion point. Removing it
leaves a space which maps continuously to the rationals with totally
disconnected fibres. With the tip present, every shadow is inseparable
from the tip and every ordinary point is inseparable from its shadow.
The space is countable, T₀, semiregular and biconnected, yet fails
complete normality. The attachment of the Appert space also has these
properties and fails sequentiality. These two examples alone supply
witnesses for many overlapping triples.

Three other constructions illustrate why the number of affected rows
can differ so much from the number of rows actually witnessed.

* The [rooted fork](../../../../content/spaces/rooted-fork/index.md)
  and the [shared extension](../../../../content/operators/shared-extension.md)
  use private isolated points to obtain regular open neighbourhoods
  while retaining a noncompact intersection of compact saturated sets.
  In the extension this works over any nontrivial T₁ space. Varying the
  original space varies the convergence properties. Products with the
  binary prefix tree also give examples of first category.
* Taking the [cofinite row extension](../../../../content/operators/cofinite-row.md)
  of the rationals gives a pseudocompact totally disconnected space
  which is not scattered. The common convergent sequence forces
  boundedness of continuous real functions. The rationals survive as
  a closed subspace.
* In a [finite support extension](../../../../content/operators/finite-support-extension.md)
  the trace of a compact saturated subset on the original space is
  compact and saturated. This gives [coherence](../../../../content/theorems/finite-support-extension-coherent.md)
  over a coherent space and makes more extensions useful as summands.

On the same 15,892 candidates, the search found 316 complete profiles
initially, 869 after bounded closure and partners (28,085 evaluations
in the two rounds), 4,640 after sums and **4,782** after extensions.
All previous witnesses were retained at the level of the 68 signs.
Among the 754 additional rows, the chosen recipes use the rooted fork
261 times, shared extensions 216 times and finite support extensions
195 times. These counts overlap. The enlarged search also found new
combinations of previously studied examples.

Of the 565 minimal triple gaps at the start, 172 each affected more
than 100 rows. They described 53 distinct sets of rows with a union
of 5,996 rows. **142 of those 172 triples** now have complete witnesses,
including 54 witnessed by the two right attachments. Altogether 483
new rows meet at least one of these triples, including 182 locally
connected semiregular examples failing coherence. Of 11,110 unresolved
rows, 1,449 meet one or more of the 349 remaining minimal triple gaps.

The 30 remaining triples above the threshold describe seven distinct
sets of rows, with 794 rows in their union. Here is one representative
of each, for further investigation. These are gaps in the search.
No literature check was made for this list.

| Conditions in addition to countable T₀ | Rows |
| --- | ---: |
| Biconnected, countably paracompact, failing limit point compactness | 176 |
| KC square, sequential, non-Hausdorff | 164 |
| Fully T₄, locally connected, failing local relative compactness | 162 |
| Completely normal, semiregular, failing countable metacompactness | 136 |
| Countably paracompact with a dispersion point, failing limit point compactness | 124 |
| Countably paracompact, KC square, failing total disconnectedness | 116 |
| Urysohn, pseudocompact, failing second countability | 112 |

## Compact components and four examples

The countable normal metacompact case gives a stronger obstruction than
the fully T₄ question requires. Each connected component is closed and
inherits normality and metacompactness. A continuous real function on
the component is constant by countability, so normality forces any two
nonempty closed subsets of the component to intersect. Metacompactness
then makes the component compact. Local connectedness makes the
components open, giving [local relative compactness](../../../../content/theorems/countable-normal-metacompact-locally-connected-implies-locally-relatively-compact.md).
This removes exactly 162 candidates.

The other three questions considered here admit examples.

* In the [descending comb](../../../../content/spaces/descending-comb/index.md),
  two private leaves at each level ensure semiregularity, even at the
  top of the chain. All predecessors of any point are comparable, giving
  complete normality. The chain prevents countable metacompactness.
* Attach an apex to countably many convergent sequences. Its neighbourhoods
  must contain all isolated points outside finitely many rows. A separate
  filter determines which row limits must be present. Continuous real
  functions are bounded for every choice of filter. A free ultrafilter
  gives the nonsequential [thick ultrafilter fan](../../../../content/spaces/thick-ultrafilter-fan/index.md).
  Requiring tails along each of countably many spines gives the
  [thick sequential fan](../../../../content/spaces/thick-sequential-fan/index.md),
  which is Fréchet–Urysohn. Both are totally separated and fail first
  countability.
* In the [binary tree with two branch limits](../../../../content/spaces/branch-pair/index.md),
  the Baire category theorem prevents Hausdorff separation of the two limits.
  In any compact subspace only finitely many branches contribute infinitely
  many words. This allows separation within that subspace and gives a
  [KC square](../../../../content/spaces/branch-pair/kc-square.md).
  The example is even Fréchet–Urysohn.

Comparing the full tuples of signs against the previous inventory gives
**267 fewer unresolved rows**. Of 15,730 surviving candidates, 4,887
have complete witnesses and 10,843 remain unresolved. All 4,782 previously
witnessed rows survive. Of the 105 new recipes, 95 use one of the new
spaces. The descending comb occurs in 68, the binary tree in 17, the
ultrafilter fan in five and the sequential fan in six. These counts
overlap. The other ten come from broadening the final extension step.

| Original triple | Before | Excluded | Newly witnessed | Remaining |
| --- | ---: | ---: | ---: | ---: |
| Fully T₄, locally connected, failing local relative compactness | 162 | 162 | 0 | 0 |
| Completely normal, semiregular, failing countable metacompactness | 136 | 0 | 50 | 86 |
| Urysohn, pseudocompact, failing second countability | 112 | 0 | 4 | 108 |
| KC square, sequential, non-Hausdorff | 164 | 0 | 16 | 148 |

We included all four spaces as product and closed-point wedge partners.
The search found 320 complete rows initially, 882 after bounded closure
and partners (28,442 evaluations in the two rounds), and 4,729 after
sums. The last step now takes open and closed extensions of every
complete profile. This keeps extensions in the search when a product
supplies a shorter witness for a profile previously obtained as a sum.

The 278 remaining minimal triple gaps cover 1,071 rows. Above the
100-row threshold the three remaining groups are biconnectedness
with countable paracompactness and failure of limit point compactness
(176), the corresponding dispersion point question (124), and
countable paracompactness with KC square and failure of total
disconnectedness (116).

## Paracompact spaces with a dispersion point

The [dyadic trees of integer lines](../../../../content/families/dyadic-trees/index.md)
answer all three questions with examples. The common tip is a
dispersion point, so the space is biconnected. In fact both examples
are T₁ and semiregular. The positive integers on the initial line
have no accumulation point.

The important feature of the child rule is the difference between
distances one and two. Neighbouring integers share an odd child on
every successor line. As the same filter is used at both integers,
their neighbourhoods intersect. This forces a clopen set containing
the tip to contain every line. In contrast, children of integers at
distance at least two remain at distance at least two. Given an open
cover, the three members chosen at a point and its two neighbours
therefore suffice to cover the closure of a smaller neighbourhood
of that point. At the tip a single member suffices. The resulting
[locally finite refinement](../../../../content/families/dyadic-trees/values/paracompact.md)
uses countability.

The cofinite filter gives a sequential example with a sequence
converging to two different points. A free ultrafilter instead forces
every compact set missing the tip to be finite. The latter space
[has a KC square](../../../../content/families/dyadic-trees/values/kc-square.md)
despite being connected and non-Hausdorff.

The 18 minimal triple gaps above 100 rows represented three distinct
sets with 276 rows in their union. All 18 triples have witnesses now.
Six distinct complete rows belong to that union. The two trees each
witness the first two groups. The ultrafilter tree and four further
constructions witness the KC-square group. These groups overlap.

| Original triple | Before | Newly witnessed | Remaining |
| --- | ---: | ---: | ---: |
| Biconnected, countably paracompact, failing limit point compactness | 176 | 2 | 174 |
| Countably paracompact with a dispersion point, failing limit point compactness | 124 | 2 | 122 |
| Countably paracompact, KC square, failing total disconnectedness | 116 | 5 | 111 |

Including both trees as product and wedge partners gave 322 complete
profiles initially, 903 after bounded closure and partners (28,510
evaluations in the two rounds), 4,774 after sums and **4,932** after
extensions. All 4,887 previous profiles remain witnessed. Among the
45 additional rows, 16 chosen recipes use the cofinite tree and 31
use the ultrafilter tree, including two using both. The projection
still contains 15,730 candidates, with **10,798 unresolved**.
The 233 remaining minimal triple gaps cover 926 rows. The largest
now affects 98.

## Conjunctions of any length

At `f13c36257` no missing triple affected 100 unresolved rows. Allowing
more signs gave **1,180** distinct inclusion-maximal sets of at least
100 unresolved rows described by unwitnessed conjunctions. They
overlap. The largest contained 1,494 rows, for semiregular, locally
connected, sequential spaces that fail local path connectedness.

Several theorems exclude whole sets of rows. For example, every
[scattered first-countable locally connected space is locally path connected](../../../../content/theorems/scattered-first-countable-locally-connected-implies-locally-path-connected.md),
excluding 366 rows. Another 104 are excluded by
[Hausdorff separation](../../../../content/theorems/countable-t1-coherent-semiregular-locally-compact-implies-t2.md)
for coherent semiregular locally compact countable T₁ spaces. Other
exclusions use [extremal disconnectedness](../../../../content/theorems/extremally-disconnected-countably-paracompact-pseudocompact-implies-countably-compact.md),
the [Baire property](../../../../content/theorems/countable-t1-semiregular-weakly-locally-compact-implies-baire.md)
and the existence of a [focal point](../../../../content/theorems/countable-semiregular-weakly-locally-compact-dispersion-focal.md).

Three constructions illustrate the remaining difficulties.

* The [double lower Vietoris extension](../../../../content/spaces/double-lower-mad/index.md)
  contains a closed nonsequential subspace while remaining compact,
  locally compact, coherent and semiregular.
* The [shrinking wedge of ultrafilter trees](../../../../content/spaces/shrinking-tree-wedge/index.md)
  is locally connected, semiregular and KC. Taking one non-root point
  from each arm gives a sequence of distinct points converging to the root.
* The [private extension of the parity tree](../../../../content/spaces/parity-tree-private/index.md)
  is coherent, semiregular, locally compact and locally connected.
  It fails local path connectedness. A putative path in the tree would
  give [nested closed time intervals](../../../../content/spaces/parity-tree/locally-path-connected.md)
  on which its values lie at ever greater depths. A time common to
  them all would require a point of infinite depth.

The comparison below uses the same 68 main properties at both
checkpoints. The second line uses the mathematical inputs at
`b04a0a517` with the expanded search described below.

| Inputs | Projected rows | Complete witnesses | Unresolved | Maximal gaps of at least 100 |
| --- | ---: | ---: | ---: | ---: |
| After the triple search | 15,730 | 4,932 | 10,798 | 1,180 |
| After the unrestricted search | 14,428 | 10,240 | 4,188 | 0 |

The theorems removed 1,302 rows. The constructions and the expanded
closure search supplied 5,308 additional complete profiles, preserving
all 4,932 earlier ones. Of the 1,494 rows in the largest original group,
316 were excluded and 768 gained a complete witness, leaving 410.

The last two large gaps in the search were the local path question
for coherent semiregular locally compact locally connected spaces
(208 rows) and the question whether semiregular locally connected KC
spaces must be sequentially discrete (100 rows). The parity tree
extension and related constructions realised 110 rows in the former
group. The shrinking wedge settles the latter question even though
all 100 complete profiles in that group remain unresolved.

With only complete profiles as witnesses there would still be 14
maximal gaps at the 100-row threshold. Including partial witnesses,
the largest gap affects **99** rows. One description is Fréchet–Urysohn
and biconnected, failing semiregularity, compactness, the KC property
of the square, local compactness and local path connectedness.
There are 227 minimal missing triples affecting 723 rows in total,
with a maximum of 96 rows for one triple.

One can check the 100-row threshold independently of the search
heuristics. The 10,240 complete recipes together with five partial
examples suffice. Starting with the corresponding inventory, run

```sh
uv run tools/countable_t0.py --replay work/countable-t0/rows.csv \
  --also marked-rationals --also list-dispersion-space \
  --also 'product(open-extension-arens-space,ray-tip)' \
  --also 'wedge(sierpinski-space,marked-rationals)' \
  --also shrinking-tree-wedge
```

This reads just the recipe column, recomputes each profile under
the current theory and projects the SAT problem afresh. Omitting
the five extra recipes isolates the contribution of complete profiles.

Replaying this inventory at `61a9dd0f5`, after merging `c10162590`,
gave 14,426 candidates, the same 10,240 complete profiles and 4,186
unresolved rows. No unwitnessed conjunction reached 100 rows.
The merged theory includes an independent proof of the same
[countable compactness criterion](../../../../content/theorems/extremally-disconnected-countably-paracompact-pseudocompact-implies-countably-compact.md),
so only one proof is retained.

## Method and scope

The [script](../../../../tools/countable_t0.py) uses the unconditional
pair-audit theory, including catalogue exclusions and the unconditional
consequences of splitting on CH. SAT blocks each distinct assignment
on the 68 main variables, existentially quantifying the others. The
witness pool starts with named spaces, proved existence statements and
unconditional study recipes. The study search takes two balanced rounds
from named countable T₀ spaces, capped at 5,000 retained profiles. The
initial run evaluated 29,869 constructions in these rounds and the
finite faces run evaluated 29,950. The extra
unary, product and wedge searches also use unnamed witnesses.

For finite sums of nonempty spaces the connectedness signs are negative.
Negating the second-category coordinate turns its disjunction into a
conjunction. For the remaining signs require each summand to establish
all requested positives, then cover the negatives with summands that
establish them. This tests arbitrarily long finite sums over the selected
pool without enumerating their parenthesisations. The actual evidence
comes from replaying each chosen recipe with the pair-audit evaluator,
taking SAT consequences at every step and checking all 68 signs. Neither
the search nor the gap counts certify exhaustion of the constructions.

The expanded search also uses finite wedges of connected spaces with
closed points. It predicts some signs from the factors, replays the
proposals under the full theory and tries wedges and sums again after
extending the complete profiles.

Run `uv run tools/countable_t0.py --minimum-rows 80` to include groups
just below the threshold. The default is 100. The
[audit](../../../../src/topology_by_example/large_gaps.py) writes one
representative per maximal set of matching unresolved rows to
`work/countable-t0/large-gaps.csv`. It intersects the sets of matching
rows and matching witnesses together. At each step choose a surviving
witness. Every unwitnessed refinement must add some sign missing from
that witness, so these signs suffice for branching. Stop when too few
rows remain or every witness has been excluded. In the latter case
no further refinement could give a larger set.

A partial profile witnesses a conjunction only if it establishes
every requested sign on the same space. This suffices to disprove the
proposed obstruction. Counting a row as witnessed requires all 68 signs.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
