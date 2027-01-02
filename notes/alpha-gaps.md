# Where the α-chain breaks

The implication chain is
$\alpha_1\Rightarrow\alpha_{1.5}\Rightarrow\alpha_2\Rightarrow\alpha_3\Rightarrow\alpha_4$.
Number the four gaps from left to right. In gap $i$ the property on
the right of arrow $i$ holds and the property on the left fails.

## What the transversal dichotomies see

Suppose we can thin each row however we like and still make a
convergent choice. How much of the **original** rows can we recover?
For [Full](../content/properties/full-transversal-dichotomy.md) the
choice meets every row and we seek tails of infinitely many rows.
For [Partial](../content/properties/partial-transversal-dichotomy.md)
it meets infinitely many rows and we seek infinite parts of infinitely
many rows. These two tests separate the intermediate steps as follows.

$$
 \alpha_{1.5}\iff\alpha_2\land\text{Full},\qquad
 \alpha_3\iff\alpha_4\land\text{Partial}.
$$

| Gap | Strongest property present | First stronger property absent | Full | Partial | When the gap occurs |
| --- | --- | --- | --- | --- | --- |
| 1 | $\alpha_{1.5}$ | $\alpha_1$ | Yes | Yes | $E_1$ |
| 2 | $\alpha_2$ | $\alpha_{1.5}$ | No | Yes | $E_2$ |
| 3 | $\alpha_3$ | $\alpha_2$ | Either | Yes | ZFC |
| 4 | $\alpha_4$ | $\alpha_3$ | Either | No | ZFC |

Here $E_1$ says that some $\alpha_{1.5}$ space fails $\alpha_1$, and
$E_2$ that some $\alpha_2$ space fails **$\alpha_1$**. In particular,
a witness to gap 1 ensures that gap 2 occurs somewhere, even though
it cannot itself witness gap 2. Below $\alpha_4$ all four combinations
of Full and Partial occur in ZFC. Above the gaps $\alpha_1$ gives both.
Counting the possibilities gives nine profiles, with one more for
each true $E_i$. Every profile that occurs has a countable Hausdorff
Fréchet–Urysohn example with just one nonisolated point.

The [survey of sufficient conditions](transversal-survey.md) gives
the weakest hypotheses found among counted singletons and pairs,
examples separating the hypotheses and commands to reproduce the
search. The numerical comparisons further down this page refer to
their own historical snapshots.

### Guide to the papers

* Begin with [the three row ideals](../journal/00122-row-ideals-convergent-sequences/article.md), then
  [the two dichotomies and the complexity of convergence](../journal/00123-transversal-dichotomies-convergence/article.md)
  and [the proof of the profile table](../journal/00124-joint-profiles-transversal-dichotomies/article.md).
* For the role of definability, see [orthogonals of analytic Fréchet ideals](../journal/00126-orthogonals-analytic-frechet-ideals/article.md).
  For prescribing a triple on one array, see
  [bounded restrictions](../journal/00127-bounded-restrictions-row-ideals/article.md), [optimal row ideals below the continuum](../journal/00132-optimal-row-ideals-continuum/article.md)
  and [generalized towers](../journal/00133-large-generalized-towers/article.md).
* For products, see [the square and the countable power](../journal/00125-products-transversal-dichotomies/article.md),
  [first failures of Partial](../journal/00129-partial-transversal-powers/article.md) and
  [simultaneous failures below the bounding number](../journal/00130-full-transversal-small-powers/article.md).
* The distinction between $E_1$ and $E_2$ reappears in
  [two small hitting subfamily principles](../journal/00128-small-hitting-alpha-gaps/article.md).
  [The three possible spectra](../journal/00131-three-alpha-spectra/article.md) can occur with the same
  values of $\mathfrak p,\mathfrak t,\mathfrak h,\mathfrak s,
  \mathfrak b,\mathfrak d,\mathfrak c$.

## What the further implications change

The third and fourth gaps **can no longer be interchanged**. For
example, [countable tightness, $\alpha_3$ and the absence of an infinite
discrete subspace imply the Fréchet–Urysohn property](../content/theorems/alpha-3-no-infinite-discrete-subspace-tight-frechet.md).
The [ordinal rows with labelled blocks](../content/spaces/ordinal-labelled-rows/index.md)
give a ZFC counterexample with $\alpha_4$ in place of $\alpha_3$.
They have a countable network, hence countable tightness. Their
[Noetherian topology makes every discrete subspace finite](../content/theorems/noetherian-implies-no-infinite-discrete-subspace.md). They fail
even sequentiality.

A completely normal $R_0$ space of pointwise countable type which is
[$\sigma$-discrete](../content/theorems/completely-normal-r0-sigma-discrete-pointwise-countable-type-alpha-3.md)
or a [$\Delta$-space](../content/theorems/completely-normal-r0-delta-set-space-pointwise-countable-type-alpha-3.md)
cannot lie in gap 4. For completely normal compact Hausdorff spaces
of finite Cantor–Bendixson rank, ruling out gap 3 as well is
[equivalent to every $Q$-set in Cantor space having cardinality below
$\mathfrak b$](../content/theorems/q-set-finite-rank-alpha-2-criterion.md).

### Restrictions affecting several gaps

* In a topological group, [$\alpha_{1.5}$ forces $\alpha_1$](../content/theorems/alpha-1-5-group-implies-alpha-1.md).
  Even $\alpha_4$ suffices if the group is
  [$\omega$-bounded](../content/theorems/alpha-4-omega-bounded-group-implies-alpha-1.md),
  of [pointwise countable type](../content/theorems/alpha-4-pointwise-countable-type-group-implies-alpha-1.md)
  or [strategically $k$-Menger](../content/theorems/alpha-4-strategic-k-menger-group-implies-alpha-1.md).
  Countable compactness alone cannot replace these hypotheses in ZFC,
  as shown by the [Boolean group in gap 3 under CH](../content/spaces/countably-compact-ramsey-group/index.md).
* On [dyadic compacta](../content/theorems/dyadic-alpha-weight-criterion.md)
  all five properties are equivalent to weight below $\mathfrak b$.
  On a weakly first countable hereditarily paracompact space,
  [scatteredness](../content/theorems/weak-hereditarily-paracompact-scattered-alpha-4-imply-alpha-1.md)
  or [$\sigma$-discreteness](../content/theorems/weak-hereditarily-paracompact-sigma-discrete-alpha-4-imply-alpha-1.md)
  also makes $\alpha_4$ imply $\alpha_1$.
* [The countable power has $\alpha_{1.5}$ exactly when the factor
  has $\alpha_1$](../content/theorems/countable-power-alpha-1-5.md).
  Gap 3 survives squaring. In gap 4 even a countable Fréchet–Urysohn
  $T_1$ space can have a [nonsequential square failing $\alpha_4$
  with countable strong fan tightness](../content/theorems/alpha-4-incompatible-fan-zfc.md).
  A [separable compact Hausdorff example](../content/theorems/compact-alpha-4-square-failure.md)
  has a sequential square that still loses $\alpha_4$.
* Compactness and weak Hausdorffness still permit [gap 4 with countable
  fan tightness and failure of countable strong fan tightness](../content/spaces/three-ideal-points/index.md).
  The [polar gap example](../content/spaces/polar-gap-two/index.md)
  is countable, compact, KC and strictly Fréchet–Urysohn. Its square
  retains $\alpha_2$ and fails sequentiality.

Two useful general tests reduce universal implications to
[compactifications of Ψ-spaces](../content/theorems/alpha-compact-psi-test.md)
or [coherent weakly first countable spaces with a focal point](../content/theorems/alpha-weak-compact-test.md).
For homogeneous witnesses in gaps 3 and 4 see the
[leading-index construction](../content/families/leading-index-groups/index.md)
following Deklan Webster's example for TBE-OP-4190. These examples
have continuous multiplication. The group implications above require
continuous inversion as well.

### Numerical effect

This comparison holds the base branch fixed. It starts after the initial
nine rules at `a5d53e2f56` and ends at `f15032fcf3`, before integrating
other work from `main`. These are **raw ZFC upper bounds** on the 273
counted properties. An assignment must extend to the uncounted
coordinates. The count includes all the implications in the change,
including those on covering properties, separation, compact subsets and
homotopy that constrain a band without mentioning its α-properties.

| Band | Initial audit | Further implications | Removed |
|---|---:|---:|---:|
| $\alpha_1$ | 163,558,202,028,213,803 | 157,799,233,208,587,450 | 5,758,968,819,626,353 |
| $\alpha_{1.5}\setminus\alpha_1$ | 144,363,325,613,052,815 | 140,914,280,560,111,416 | 3,449,045,052,941,399 |
| $\alpha_2\setminus\alpha_{1.5}$ | 144,363,530,538,528,496 | 140,936,254,659,643,714 | 3,427,275,878,884,782 |
| $\alpha_3\setminus\alpha_2$ | 144,363,530,538,528,496 | 140,936,254,659,643,714 | 3,427,275,878,884,782 |
| $\alpha_4\setminus\alpha_3$ | 144,363,530,538,528,496 | 140,933,013,296,239,706 | 3,430,517,242,288,790 |
| $\neg\alpha_4$ | 147,446,195,143,973,885 | 144,233,944,715,403,152 | 3,212,250,428,570,733 |
| **Total** | **888,458,314,400,825,991** | **865,752,981,099,629,152** | **22,705,333,301,196,839** |

The four gaps account for **13,734,114,052,999,753** of the exclusions.
The reduction is **2.56%** of the initial total. On the 130 main
coordinates the corresponding total fell from 20,414,781,558,159 to
19,973,735,192,397. Only the last three α-properties are visible there.

Fix the five α-coordinates and compare the allowed assignments to the
other 268 counted properties by SAT. **Gaps 2 and 3 still have identical
sets of assignments.** Gap 1 gives a proper subset of this common set.
Gap 4 is incomparable with it in both directions, despite a difference
of only 3,241,363,404,008 in their sizes. The same inclusion pattern
holds after integrating `dffd78b28e`. These comparisons concern the
known implications. They give no way to change an actual space from
one gap to another.

### Comparison with the integrated base

The [snapshot](../data/bounds-history/snapshots.yaml) at `432f7a86a`
records the bounds for the base integrated here. Its successor
`dffd78b28e` added just the snapshot. On this base the 130-property
ZFC count falls from **20,383,421,475,615** to **19,942,478,201,882**,
a reduction of **440,943,273,733**. In the order $\alpha_2$, gap 3,
gap 4 and $\neg\alpha_4$, the four disjoint counts are 5,327,769,404,617,
4,791,434,584,715, 4,788,314,072,555 and 5,034,960,139,995.

The four gaps on the full projection now contain **558,356,679,180,865,436**
assignments in total. The third and fourth differ in size by
3,244,593,678,476. Here are the integrated counts in chain order.

| Band | Profiles on 273 properties |
|---|---:|
| $\alpha_1$ | 155,759,081,733,804,554 |
| Gap 1 | 139,573,534,904,681,248 |
| Gap 2 | 139,595,462,956,620,888 |
| Gap 3 | 139,595,462,956,620,888 |
| Gap 4 | 139,592,218,362,942,412 |
| $\neg\alpha_4$ | 142,828,070,266,981,400 |
| **Total** | **856,943,831,181,651,390** |

The integrated theory implies the projected clauses at `f15032fcf3`.
This was checked by SAT with identical property numbering. The counts
use the exclusions from 255 additional projected clauses, counting
the equal middle bands once and copying the result.
The decrease from the snapshot's 879,076,205,552,243,061 is
**22,132,374,370,591,671**. This comparison allows for overlap
with the intervening changes to the base branch.

### Reproduction

Run `uv run --with pyganak python notes/alpha-gaps.py` for the
inclusions. Use `--main` for the main projection, `--count` for all
six bands on the full projection, or `--witnesses` to list the named
examples. To compare historical revisions, use the same copy of the
[script](alpha-gaps.py) in each checkout, with that checkout's content
and Python package. The reproduction instructions at the end refer
to the original version of the script.

The audit eliminates uncounted coordinates by resolution, testing
redundancy by SAT. It checks inclusion by asking whether a model of
one residual formula falsifies any clause of the other. For equal
residual formulas, changing the fixed α-coordinates is a bijection.
The full count uses the repository's split model counter on the
projected clauses. Equivalently, at each step one can count assignments
satisfying the earlier theory and violating at least one added clause.
A fresh variable equivalent to the violation of each clause has a
unique value for every assignment, so this also counts each loss once.

## Initial audit at `a5d53e2f56`

The remainder of this note records the initial comparison against
`90801d0030`. Its symmetry conclusions and counts apply to that pair
of revisions.

The four intermediate cases account for **65.0% of the raw ZFC upper bound**
on the 273 counted properties. The restrictions below remove about 0.0054%
of the total. The large unresolved contribution comes from the theory
allowing almost every remaining pattern in one gap to recur in all four.
In particular, whenever $\alpha_4$ holds and $\alpha_2$ fails, **flipping
$\alpha_3$ alone** preserves every constraint on single-space profiles,
even in each of the 33 conditional contexts.

The chain in this catalogue is
$\alpha_1\Rightarrow\alpha_{1.5}\Rightarrow\alpha_2\Rightarrow\alpha_3\Rightarrow\alpha_4$.
A gap means the property on the right holds and the one on the left fails.
The comparison below uses the theory at `90801d0030` as the baseline.

### A test for each gap

Use countably infinite sets $S_n$ converging to the same point $x$.
They can be taken pairwise disjoint in **all four** tests. Write
“almost contains” for containment up to finitely many exceptions. The
negative assertion in each line holds against **every** set converging
to $x$, including sets chosen after seeing the entire family.

| Holds | Fails | What a single family forces | What can still be selected |
|---|---|---|---|
| $\alpha_{1.5}$ | $\alpha_1$ | Infinitely many rows each lose infinitely many points. | Almost all of each of infinitely many rows. |
| $\alpha_2$ | $\alpha_{1.5}$ | Only finitely many rows can be almost contained. | Infinitely many points from **every** row, even after arbitrary infinite thinning. |
| $\alpha_3$ | $\alpha_2$ | Infinitely many rows must be missed **entirely**. | Infinite intersections with infinitely many rows after arbitrary infinite thinning. |
| $\alpha_4$ | $\alpha_3$ | Only finitely many rows can have infinite intersection. | After arbitrary thinning and restriction to infinitely many rows, both a converging selection and one avoiding a single neighbourhood on the **same** infinite subfamily. |

Here a selection uses one point per retained row. For the last line,
write $T_i$ for the remaining parts of the chosen rows. If each
neighbourhood contained all but finitely many $T_i$ in full, then
$\bigcup_iT_i$ would converge, contradicting the negative assertion.
Choose a neighbourhood $U$ witnessing failure. On the infinitely many
indices with $T_i\setminus U\ne\varnothing$, apply $\alpha_4$ to
$T_i\cap U$, which is still infinite. Use the indices hit by this
witness for both selections. The neighbourhood and subfamily can
depend on the thinning.

The distinction between the last two tests matters. Failure of
$\alpha_2$ initially promises just one row with finite intersection.
Replacing each original row by infinitely many disjoint infinite
pieces converts this into infinitely many wholly missed rows. This
repetition would destroy the obstruction to $\alpha_3$, where one must
take just one piece per original row.

See the proofs for
[$\alpha_{1.5}$](../content/theorems/alpha-1-5-not-1.md),
[$\alpha_2$](../content/theorems/alpha-2-not-1-5.md),
[$\alpha_3$](../content/theorems/alpha-3-not-2.md) and
[$\alpha_4$](../content/theorems/alpha-4-not-3.md), and
[the formal statements](../lean/TopologyByExample/Theorems/AlphaBreaks.lean).
The [countable Fréchet test](../content/theorems/alpha-countable-frechet-test.md)
explains why small spaces suffice to separate the properties. It
changes the topology, so it need not preserve unrelated properties.

### Restrictions and ways of constructing examples

* **First gap.** A [compatible group structure](../content/theorems/alpha-1-5-group-implies-alpha-1.md)
  rules it out, with no separation hypothesis. This uses the perturbation
  idea of Tsaban and Zdomskyy, also used in the solution to TBE-OP-3290.
  The [general lemma](../lean/TopologyByExample/Theorems/AlphaPerturbations.lean)
  allows continuous recovery of the first coordinate from a perturbed
  value and the parameter. In particular, a
  [convergent sequence of distinct points in the other factor](../content/theorems/product-alpha-1-5-convergent-sequence.md)
  forces $\alpha_1$ in the first factor of an $\alpha_{1.5}$ product.
* **Second gap.** Squaring any first-gap example puts it here. Indeed
  failure of $\alpha_1$ supplies a [nontrivial convergent sequence](../content/theorems/not-has-nontrivial-convergent-sequence-implies-alpha-1.md).
  The product therefore fails $\alpha_{1.5}$, and retains
  [$\alpha_2$](../content/theorems/product-alpha-2.md). A space already
  in the second gap stays there on squaring, since each factor embeds.
* **Third gap.** Both [$\alpha_2$](../content/theorems/product-alpha-2.md)
  and [$\alpha_3$](../content/theorems/product-alpha-3.md) are equivalent
  on nonempty products to holding in both factors. Thus the third gap
  also persists on squaring. Further, compactifying a weakly locally
  compact submetrizable space [always gives $\alpha_3$](../content/theorems/one-point-submetrizable-alpha-3.md).
  The compactification of the [full binary branch Ψ-space](../content/spaces/compact-psi-full-tree/index.md)
  shows the limit of this result. It is strongly Fréchet but fails
  [strict Fréchet selection](../content/spaces/compact-psi-full-tree/strictly-frechet-urysohn.md),
  hence [fails $\alpha_2$](../content/theorems/frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md).
* **Fourth gap.** A product of two $\alpha_4$ spaces can fail $\alpha_4$
  only if **both** factors are in this gap, by
  [the mixed product theorem](../content/theorems/product-alpha-3-alpha-4.md).
  Multiplication by any nonempty $\alpha_3$ space preserves this gap
  exactly. An example obtained by one-point compactification must lack
  compact neighbourhoods somewhere in the original space or fail
  submetrizability there. The [square counterexample](../content/theorems/alpha-4-square-failure.md)
  in the later comparison shows that $\alpha_4$ can be lost.

See also the [formal product consequences](../lean/TopologyByExample/Theorems/AlphaGapProducts.lean).

All four gaps exclude first countability, a
[σ-locally finite $k$-network](../content/theorems/alpha-4-sigma-locally-finite-k-network-implies-alpha-1.md)
and, by the [game argument](../content/theorems/alpha-4-strategic-k-menger-implies-alpha-1.md),
the conjunction of strategic $k$-Mengerness with countable closed
pseudocharacter. In particular, a Hausdorff strategically $k$-Menger
example in **any** gap must have a non-$G_\delta$ point. The game
implies Lindelöfness, so [closed pseudocharacter](../content/theorems/lindelof-t2-gdelta-points-imply-countable-closed-pseudocharacter.md)
would otherwise be countable. The proof first produces
[a relatively compact set absorbing convergence](../content/theorems/alpha-4-strategic-k-menger-absorption.md).
With countable closed pseudocharacter the resulting decreasing families
also give [weak first countability in sequential spaces](../content/theorems/alpha-4-strategic-k-menger-sequential-weak-base.md).

Under the [Laver principles](../content/theorems/laver-alpha-2-implies-alpha-1.md)
the first two gaps are empty. Under $\mathfrak b=\aleph_1$
[dyadic spaces](../content/theorems/bounding-aleph-one-dyadic-alpha-4.md)
cannot be in any gap. The two restrictions use different hypotheses.

### Named examples

The following named spaces had both adjacent values certified at
`a5d53e2f56`. The table omits examples known only to separate
nonadjacent levels and expressions built from several spaces.

| Gap | ZFC | Under CH |
|---|---|---|
| $\alpha_{1.5}\land\neg\alpha_1$ | None in this list | [Matrix](../content/spaces/matrix-alpha-1-5/index.md) |
| $\alpha_2\land\neg\alpha_{1.5}$ | None in this list | [Matrix](../content/spaces/matrix-alpha-2/index.md), [Michael tower function space](../content/spaces/cp-michael-tower/index.md) |
| $\alpha_3\land\neg\alpha_2$ | [Increasing words](../content/spaces/increasing-word-tree/index.md), [compactified branch Ψ-space](../content/spaces/compact-psi-full-tree/index.md) | [Matrix](../content/spaces/matrix-alpha-3/index.md) |
| $\alpha_4\land\neg\alpha_3$ | [Labelled almost-disjoint family](../content/spaces/labelled-almost-disjoint-space/index.md), [labelled closed sets](../content/spaces/labelled-closed-sets/index.md), [punctured van Douwen space](../content/spaces/punctured-van-douwen/index.md) | [Matrix](../content/spaces/matrix-alpha-4/index.md) |

### Counting the room left by the theory

An assignment here satisfies the checked implication clauses after
existentially eliminating the uncounted properties. Existence of a
space realising it is a further question. These counts use all 273
counted properties, including all five α-properties. They are the
raw ZFC upper bounds, before conditional exclusions or any estimate
of the number of realised assignments.

| Band | Before | After |
|---|---:|---:|
| $\alpha_1$ | 163,558,266,298,263,485 | 163,558,202,028,213,803 |
| $\alpha_{1.5}\land\neg\alpha_1$ | 144,375,534,908,602,720 | 144,363,325,613,052,815 |
| $\alpha_2\land\neg\alpha_{1.5}$ | 144,375,534,908,602,720 | 144,363,530,538,528,496 |
| $\alpha_3\land\neg\alpha_2$ | 144,375,534,908,602,720 | 144,363,530,538,528,496 |
| $\alpha_4\land\neg\alpha_3$ | 144,375,534,908,602,720 | 144,363,530,538,528,496 |
| $\neg\alpha_4$ | 147,446,195,143,973,885 | 147,446,195,143,973,885 |
| **Total** | **888,506,601,076,648,250** | **888,458,314,400,825,991** |

The equality is stronger than a coincidence of counts. Fix each gap in
turn and erase all five α coordinates. In the baseline **exactly the
same set of assignments** on the remaining 268 coordinates occurs in
all four gaps. The last three still agree afterwards. The first now
also excludes spaces admitting a topological group structure.
The projection matters. For example, strict Fréchet selection is
uncounted. It follows from Fréchet–Urysohn plus $\alpha_2$ and is
impossible without $\alpha_2$.

For the **third and fourth gaps**, even projection is unnecessary.
Fix $\alpha_4$ true and $\alpha_2$ false. For each setting of the other
391 properties the clauses allow both values of $\alpha_3$ or neither.
The audit checks both directions on all 394 properties before and
after the changes, first in ZFC and then with each context's extra
clauses. This symmetry is a limitation of the implication theory.
It gives no operation on spaces that switches the value of $\alpha_3$.

The game condition removes 12,004,370,074,224 assignments from each gap.
The group condition removes 204,971,908,187 in the first gap, with
46,432,506 counted by both. The sequential weak-base conclusion
removes a further 64,270,049,682 in the $\alpha_1$ band. In total
48,286,675,822,259 assignments disappear, of which 48,222,405,772,577
are in the four gaps. The $\neg\alpha_4$ band is unchanged.

On the 130 counted main properties only $\alpha_2,\alpha_3,\alpha_4$
remain visible. The two visible gaps each decrease from 4,911,087,642,981
to 4,910,697,836,532, a loss of 389,806,449 per gap. The first two
gaps on the full list project into the $\alpha_2$ band here. Adding
their separate counts on this smaller list would double-count profiles.
The combined $\alpha_2$ band loses 14,328,993, bringing the reduction
across all 130 main properties to 793,941,891. Their total goes from
20,415,575,500,050 to 20,414,781,558,159.

The separate upper bound across all listed axiom contexts projects
uncounted variables independently in each context and intersects
the resulting sets of counted assignments.
The first two gaps fail the Laver test. In each of the last two gaps the game rule
excludes 9,276,031,677,876 such assignments. Another 29,499,139 have
dyadicity and fail the new $\mathfrak b=\aleph_1$ test. The overlap
is zero. Each gap thus loses 9,276,061,177,015 assignments, going from
101,709,883,789,615,382 to 101,700,607,728,438,367 across contexts.
These losses do not add to the ZFC loss above.

At this stage the main opportunity was to distinguish the last two gaps
on the counted coordinates. Any further consequence just of
$\alpha_4\land\neg\alpha_1$ acts on all four bands at once. The
[sequences and compact covers study](../content/slices/sequences-and-k-covers.md)
already realises every allowed combination on its twenty properties,
with 5,184 possibilities for the other seventeen properties at each of
the four patterns of $\alpha_2,\alpha_3,\alpha_4$.
The game argument uses two properties outside this list, Hausdorffness
and $G_\delta$ points. For a fourth-gap example, the simultaneous selections
above give a more specific test to use on proposed constructions.

### Reproduction

From the repository root at `a5d53e2f56` run
`uv run --with pyganak python notes/alpha-gaps.py --witnesses --gains`.
Add `--count` to count the large bands from scratch. Use `--main` for the
130 main coordinates, `--study` for the twenty-property study and
`--conditional` for the last two gaps across axiom contexts.
The original audit omits the nine implication and transfer
records in this batch for its baseline, then reloads the full content.
It eliminates uncounted variables by resolution, dropping only clauses
already implied by those retained. It checks both inclusions by SAT
after fixing the five bits, and checks the complete projected change
against the three counted clauses. The numerical counts use the
repository's model counter. For the two outer bands the initial run
used the equivalent projected clauses with `split_model_count`.
The script can also count these directly from the original clauses. All
literals used to count the exclusions are counted coordinates, so
different completions in auxiliary variables cannot inflate the losses.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
