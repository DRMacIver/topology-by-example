# Where the α-chain breaks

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

## A test for each gap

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

## Restrictions and ways of constructing examples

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
  submetrizability there. These tests leave the square of a general
  fourth-gap space undecided.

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

## Named examples

These are the named spaces with both adjacent values certified after
the changes. The table omits examples known only to separate
nonadjacent levels and expressions built from several spaces.

| Gap | ZFC | Under CH |
|---|---|---|
| $\alpha_{1.5}\land\neg\alpha_1$ | None in this list | [Matrix](../content/spaces/matrix-alpha-1-5/index.md) |
| $\alpha_2\land\neg\alpha_{1.5}$ | None in this list | [Matrix](../content/spaces/matrix-alpha-2/index.md), [Michael tower function space](../content/spaces/cp-michael-tower/index.md) |
| $\alpha_3\land\neg\alpha_2$ | [Increasing words](../content/spaces/increasing-word-tree/index.md), [compactified branch Ψ-space](../content/spaces/compact-psi-full-tree/index.md) | [Matrix](../content/spaces/matrix-alpha-3/index.md) |
| $\alpha_4\land\neg\alpha_3$ | [Labelled almost-disjoint family](../content/spaces/labelled-almost-disjoint-space/index.md), [labelled closed sets](../content/spaces/labelled-closed-sets/index.md), [punctured van Douwen space](../content/spaces/punctured-van-douwen/index.md) | [Matrix](../content/spaces/matrix-alpha-4/index.md) |

## Counting the room left by the theory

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

A substantial remaining opportunity is to distinguish the last two gaps
on the counted coordinates. Any further consequence just of
$\alpha_4\land\neg\alpha_1$ acts on all four bands at once. The
[sequences and compact covers study](../content/slices/sequences-and-k-covers.md)
already realises every allowed combination on its twenty properties,
with 5,184 possibilities for the other seventeen properties at each of
the four patterns of $\alpha_2,\alpha_3,\alpha_4$.
The game argument uses two properties outside this list, Hausdorffness
and $G_\delta$ points. For a fourth-gap example, the simultaneous selections
above give a more specific test to use on proposed constructions.

## Reproduction

From the repository root run `uv run --with pyganak python notes/alpha-gaps.py --witnesses --gains`.
Add `--count` to count the large bands from scratch. Use `--main` for the
130 main coordinates, `--study` for the twenty-property study and
`--conditional` for the last two gaps across axiom contexts.
[The audit](alpha-gaps.py) omits the nine implication and transfer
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
