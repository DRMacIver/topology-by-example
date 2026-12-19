# Investigating the ranked triples

The input ranks are frozen in [triples.csv](triples.csv). The ranking is
evidence of a gap at `5fac2c6ac` within a bounded search. It supplies no
proof of impossibility. We kept the ranks fixed while incorporating
new witnesses and exclusions from main. For the overall reductions
see [the comparison with main](#effect-against-main) and
[the comparison on one base](#comparison-on-one-base).

## Results for all 1,000 ranks

[status.csv](status.csv) preserves the three signed properties in rank
order. The evidence column gives a space or construction, a sufficient
set of theorem identifiers, or a research note. The latter can be
searched for the rank. A tilde negates a property. The outcome of a
rank describes the best evidence found here. Other partial information
can coexist with it.

| Outcome | Ranks | Evidence |
| --- | ---: | --- |
| Witness | 104 | Unconditional profiles from checked space facts, implications and operator rules |
| Impossible | 55 | The cited ZFC clauses contradict the three signs |
| Informal witness | 608 | Candidate construction and argument |
| Informal exclusion | 2 | Arguments at ranks 375 and 395 |
| Conditional witness | 1 | The Suslin line at rank 353, assuming a normal binary Souslin tree |
| Conditional candidate | 4 | Informal examples under CH at 365, 397 and 855, and under diamond at 954 |
| Open | 226 | Neither direction settled in the search |

The first two rows are consequences of the verified library. A replay
combines the original facts externally. It does not certify all 159
conjunctions as separate Lean declarations. The informal arguments
need checking and formalisation. None was used to change the bound.
At ranks 1 and 3 we found witnesses, although excluding either one
would have removed a large fraction of the initial models. The
[closed extension of the branching fan](../../content/spaces/closed-extension-branch-fan/index.md)
alone accounts for 30 of the 104 witness entries.

The [catalogue](../open-problems-survey/catalogue.json) lists all 231
unresolved ZFC questions, including the five with conditional evidence.
The [continuum bound for hereditarily Lindelöf spaces with a countable
dispersion set](../../content/theorems/hereditarily-lindelof-countable-dispersion-continuum.md)
settles rank 165 (TBE-OP-11295). Cantor’s theorem puts the cardinality of
any such space strictly below the required minimum. At ranks 471 and 952 the
given strategy implies strategic Menger and hence Lindelöfness. A
[Lindelöf P-space](../../content/theorems/lindelof-p-space-implies-omega-rothberger.md)
is ω-Rothberger and therefore Rothberger. Together with strategic Menger
this gives [strategic Rothberger](../../content/theorems/rothberger-strategically-menger-implies-strategically-rothberger.md).
These three exclusions came after the numerical comparisons below and
are absent from those figures.

Rank 372 reuses TBE-OP-9503. TBE-OP-11270 through TBE-OP-11500 carry
10 points apiece, the same as the existing question. Each new record
gives three pair witnesses. The last digits of a `RankedTriple` Lean
name give the original rank. The questions are in
[part 1](../../lean/TopologyByExample/OpenProblems/FrontierMined/RankedTriples01.lean),
[part 2](../../lean/TopologyByExample/OpenProblems/FrontierMined/RankedTriples02.lean)
and [part 3](../../lean/TopologyByExample/OpenProblems/FrontierMined/RankedTriples03.lean).
Rank 27 also has a catalogue ID because the corner cube
[solves TBE-OP-11129](../../data/open-problems/solutions/TBE-OP-11129.yaml).

### Search and replay

For each conjunction we tested feasibility and forced signs against
the ZFC rules, compared with existing existence questions up to SAT
equivalence, and looked for witnesses in the library, the local
π-Base snapshot and constructions. The search included sums,
products, wedges and pointwise function spaces, testing both operand
orders. We tried further operators on the resulting candidates.
A consistent SAT profile by itself supplies no space. The absence
of a witness in these finite searches leaves the question open.

The research notes are grouped by [covers](triple-covers.md),
[compact tests](triple-compact.md), [paths](triple-paths.md),
[cut points](triple-cut-points.md), [fixed points](triple-fixed-points.md),
[homotopy](triple-homotopy.md), [rigidity](rigid.md),
[orbits](orbits.md), [Scott spaces](scott.md) and further
[examples](other-witnesses.md) [including rank 461](more-examples.md).
The status table supersedes earlier provisional lists in those notes.

Run from the repository root with the project dependencies.

```sh
uv run python notes/triple-priorities/replay.py
uv run python notes/triple-priorities/replay.py --search work/ranked-evidence.csv
```

The first command checks the recorded witnesses, exclusions, signed
catalogue statements and bounties. For informal evidence it checks
only that the note mentions the rank. The second repeats the wider
library search, including conditional contexts, into a fresh file.
It uses the [additional recipes](recipes.txt) together with the
pair search. Later changes to the library can change the results.

### Effect against main

The [snapshot](../../data/bounds-history/snapshots.yaml) at `9a0fbb632`
already includes the first two checkpoints. The remaining work reduces
its 305-property ZFC bound by **8.2436%**. The [comparison on one base](#comparison-on-one-base)
below measures the whole investigation, including those two checkpoints.
These percentages overlap.

| Counting context | Snapshot | After investigation | Additional profiles removed |
| --- | ---: | ---: | ---: |
| ZFC | 4,125,895,504,847,919,341 | 3,785,772,864,470,745,867 | 340,122,640,377,173,474 |
| Including conditional clauses | 1,472,328,985,055,155,197 | 1,348,900,386,023,146,598 | 123,428,599,032,008,599 |

For this comparison, take the common base through rank 433, then
apply the seven intervening implications from main in theorem ID
order, then the implication for rank 614. At each step count only
models of the preceding formula which violate the next implication.
We checked mutual SAT entailment between the resulting ZFC clauses
before the last step and the library at `0605c48f8`. The last
implication removes 7,083,308,376,988,920 ZFC profiles on that base.
The counts above credit no changes made by other work.

## Original investigation plan

* Covers. Start with 1, 10, 17, 19 and 23. For 1, analyse the failure
  of shrinking in a nonregular Lindelöf space. Check whether local finiteness
  alone suffices to group an indexed refinement.
* Compact tests. Start with 3, 4, 6, 7 and 12. Test the universal
  implications and possible examples with nonclosed diagonals against
  the actual definitions of the separation properties.
* Paths. Start with 2, 5, 8, 11, 14, 15, 16, 18, 20 and 22. Check
  local contractibility, path images and the known non-Hausdorff
  counterexamples, including the interval with absorbing tails.

Each parcel aims at a written mathematical argument first. Record usable
statements and witnesses with ranks, unresolved obstacles and evidence.
Keep drafts in staging and proof development in Wip until checked.
The coordinator owns updates to the comparison, further searches, the
catalogue, integration, independent review and validation.

## Rank 21

In a [Rothberger space with countable pseudocharacter](../../content/theorems/rothberger-gdelta-compact-subsets.md)
every compact subset is countable. Applying this to the image of a path
settles rank 21. Two other consequences concern countable tightness in
compactly coherent spaces and countability under σ-relative compactness.

At `ecad5720a` there were 5,647,019,300,467,124,549 ZFC profiles. For
each implication in the order below, count profiles satisfying its
hypotheses and the negation of its conclusion, then add the implication
before counting the next. The second column of counts uses all the
conditional clauses as well. These are exact counts using PyGanak on
the 305-variable formulas, with the equivalence checks in
[prepare.py](prepare.py). None of the nine ranked triples already
excluded on this base (32, 124, 466, 704, 764, 787, 811, 948, 988)
contributes to these reductions.

| Consequence | ZFC rows removed | Rows removed with conditional clauses |
| --- | ---: | ---: |
| [Constant paths](../../content/theorems/rothberger-gdelta-paths.md) | 95,208,700,952,218,688 | 13,106,653,623,802,968 |
| [Countability](../../content/theorems/rothberger-gdelta-sigma-relative.md) | 85,788,060,161,792 | 11,416,031,578,980 |
| [Countable tightness](../../content/theorems/rothberger-gdelta-compact-tests.md) | 14,651,330,635,872 | 2,774,350,178,206 |
| **Total** | **95,309,140,343,016,352** | **13,120,844,005,560,154** |

This removes 1.6878% of the ZFC bound, leaving 5,551,710,160,124,108,197.

## Rank 73

Every [σ-compact pseudoradial space is compactly coherent](../../content/theorems/pseudoradial-sigma-compact-implies-k1-space.md).
A transfinite sequence witnessing failure of compact coherence would
eventually avoid every compact set. A countable compact exhaustion
would give it a cofinal subsequence indexed by the natural numbers,
whose range with its limit is itself compact.

Using the same counting procedure after rank 21 gives 154,549,703,820,688,684
further ZFC rows removed (2.7838% of the remainder), leaving
5,397,160,456,303,419,513. With the conditional clauses the further reduction
is 59,698,738,007,554,348 rows. The counts for rank 73 alone on `ecad5720a`
are identical, so the two checkpoints have disjoint effects.

## Third checkpoint

After integrating `a32e97b9a` the first two checkpoints together exclude
225,230,698,749,227,928 ZFC profiles and 68,115,230,316,090,591 with
the conditional clauses. These replace the earlier measurements when
using the new base. On that base the next seven implications give the
following **additional** exact reductions in this order.

| Rank | Implication | ZFC | With conditional clauses |
| ---: | --- | ---: | ---: |
| 228 | [Pseudoradial Gδ spaces are sequential](../../content/theorems/gdelta-space-pseudoradial-implies-sequential.md) | 12,397,323,763,929,588 | 4,350,907,868,767,518 |
| 926 | [Compact coherence and R₁ imply compact generation](../../content/theorems/k1-space-r1-implies-k2-space.md) | 7,123,261,411,404,148 | 2,826,104,208,722,320 |
| 909 | [Well-based R₀ spaces with open path components are first countable](../../content/theorems/well-based-r0-open-path-components-implies-first-countable.md) | 13,402,553,737,341,876 | 4,966,980,554,978,186 |
| 157 | [Local relative compactness and para-Lindelöfness imply strong paracompactness](../../content/theorems/para-lindelof-locally-relatively-compact-implies-strongly-paracompact.md) | 15,845,779,162,590,106 | 4,851,575,481,434,544 |
| 81 | [Hereditarily Lindelöf k₃-spaces are sequential](../../content/theorems/hereditarily-lindelof-k3-space-implies-sequential.md) | 4,135,636,045,671,018 | 1,607,972,508,563,468 |
| 518 | [Hereditarily paracompact k₃-spaces are sequential](../../content/theorems/hereditarily-paracompact-k3-space-implies-sequential.md) | 4,551,068,582,611,670 | 1,903,227,105,761,802 |
| 188 | [Countable spread in k₃-spaces implies countable tightness](../../content/theorems/countable-spread-k3-space-implies-countable-tightness.md) | 2,894,867,618,242,964 | 1,182,442,907,410,632 |
| | **Total** | **60,350,490,321,791,370** | **21,689,210,635,638,470** |

The new theory entails all clauses of the previous one by SAT checks
on both formulas. The ZFC count at `a32e97b9a` is
5,227,835,343,281,343,090. This leaves 5,002,604,644,532,115,162
after the first two checkpoints and 4,942,254,154,210,323,792 after
the third, a further 1.2064% reduction. The count at rank 909 uses the
stronger R₀ theorem, including the case where T₁ fails.

The [countable fan of fences](../../content/spaces/countable-fence-fan/index.md)
answers rank 1, the [rational cylinder](../../content/spaces/mad-rational-cylinder/index.md)
answers rank 3 and the [modified cube](../../content/spaces/corner-cube/index.md)
answers rank 27, which is also TBE-OP-11129. The
[closed extension of the branching fan](../../content/spaces/closed-extension-branch-fan/index.md)
alone supplies 30 signed triples, some with other known witnesses.
These examples do not contribute to the reductions in the table.

## Fourth checkpoint

At `75da15626` the first two checkpoints are on main. Ranks 117,
228, 322, 732 and 969 are now also excluded there. Recounting just
the remaining effects of the third checkpoint gives 43,058,216,694,967,406
ZFC profiles. After those exclusions, apply the following in order.

| Ranks | Argument | Further ZFC rows removed |
| --- | --- | ---: |
| 521, 808 | [Cut points and density](../../content/theorems/cut-point-small-density-cardinality.md) | 1,109,344,453,204,580 |
| 307 | [Compactly generated P-spaces](../../content/theorems/k2-space-p-space-implies-alexandrov.md) | 11,381,887,868,230,252 |
| 437, 694 | [Lindelöf P-spaces and k-covers](../../content/theorems/lindelof-p-space-implies-k-rothberger.md) | 12,135,391,305,282,576 |
| 346, 630 | [Lindelöf P-spaces and ω-covers](../../content/theorems/lindelof-p-space-implies-omega-rothberger.md) | 2,734,061,299,397,416 |
| 338, 399, 679 | [Markov strategy for k-covers](../../content/theorems/p-space-sigma-relatively-compact-implies-markov-k-rothberger.md) | 1,191,363,017,325,812 |
| 985 | [Markov strategy for open covers](../../content/theorems/p-space-sigma-relatively-compact-implies-markov-rothberger.md) | 426,806,070,647,584 |
| 112, 593 | [Scott spaces](../../content/theorems/scott-subparacompact-implies-ultraparacompact.md) and [C-spaces](../../content/theorems/c-space-subparacompact-implies-ultraparacompact.md) | 22,535,282,545,090,423 |
| | **Total** | **51,514,136,559,178,643** |

The exact ZFC bound at `75da15626` is 4,219,813,567,629,949,581.
It falls to 4,176,755,350,934,982,175 after the third checkpoint.
The fourth checkpoint removes 1.2334% of that remainder. Rank 149 has a witness in the
[countable ordinals with the cocompact topology](../../content/spaces/cocompact-countable-ordinals/index.md).

## Fifth checkpoint

Continuing the counts at `75da15626` after the fourth checkpoint gives
the following marginal exclusions.

| Ranks | Argument | Further ZFC rows removed |
| --- | --- | ---: |
| 38, 183, 381 | [Countable extent and a Gδ diagonal](../../content/theorems/countable-extent-gdelta-diagonal-implies-cardinality-at-most-c.md) | 23,934,312,800,398,838 |
| 74, 703 | [Strongly Choquet with Gδ points](../../content/theorems/gdelta-points-strongly-choquet-implies-sober.md) | 32,808,469,907,972,372 |
| 363 | [Strongly Choquet with Gδ closed sets](../../content/theorems/gdelta-space-strongly-choquet-implies-quasi-sober.md) | 611,756,100,735,112 |
| | **Total** | **57,354,538,809,106,322** |

This removes 1.3903% of the remaining ZFC rows.
The diagonal argument closes a small set of centres under countable
families of diagonal sections. The Choquet argument forces each
nonempty irreducible closed set to be a point closure.

## Sixth checkpoint

Rank 394 follows from [coherent k₃-spaces being KC](../../content/theorems/coherent-k3-space-implies-kc-space.md).
Each compact subset meets every compact Hausdorff test space in a
compact, hence relatively closed, subset. This one implication removes
59,725,926,887,331,122 further ZFC profiles on the same base,
1.4682% of the remainder.

## Seventh checkpoint

The next three implications on the same base remove 2.1408%
of the remaining ZFC profiles.

| Rank | Argument | Further ZFC rows removed |
| --- | --- | ---: |
| 393 | [Local Hausdorffness and hereditary Lindelöfness](../../content/theorems/hereditarily-lindelof-locally-hausdorff-implies-gdelta-points.md) | 9,593,920,284,996,904 |
| 203 | [Collectionwise normality](../../content/theorems/lindelof-normal-implies-collectionwise-normal.md) | 51,394,835,468,401,396 |
| 956 | [Open components and ultranormality](../../content/theorems/open-components-ultranormal-implies-strongly-collectionwise-normal.md) | 24,818,792,369,597,601 |
| | **Total** | **85,807,548,122,995,901** |

A [Suslin line](../../content/spaces/suslin-line/index.md) supplies rank
353 under the binary Souslin tree assumption. This is conditional
evidence only.

## Eighth checkpoint

Four implications account for the additional reductions.

| Rank | Argument | Further ZFC rows removed |
| --- | --- | ---: |
| 608 | [Subparacompact P-spaces](../../content/theorems/p-space-subparacompact-implies-ultraparacompact.md) | 860,730,702,496,736 |
| 839 | [Locally finite network layers](../../content/theorems/sigma-locally-finite-network-unique-sequential-limits-implies-coherent.md) | 13,626,030,946,447,008 |
| 283 | [Open orbits in well-filtered spaces](../../content/theorems/open-orbits-well-filtered-implies-r0.md) | 14,451,911,124,060,820 |
| 901 | [Countable basis elements](../../content/theorems/locally-countable-weight-at-most-c-implies-cardinality-at-most-c.md) | 3,141,633,298,286,264 |

The [four-point particular point space](../../content/spaces/particular-point-four/index.md)
answers rank 57. Three neighbourhoods of ordinary points force a
triple intersection at the particular point.
The [cofinite double power set](../../content/spaces/cofinite-double-power-set-reals/below-measurable.md)
answers rank 553 in ZFC by closure under taking power sets.

## Final implications

The two [local countability arguments](more-examples.md) give
basic disconnectedness. With [open path components](../../content/theorems/locally-countable-open-path-components-implies-basically-disconnected.md)
they exclude rank 198 and remove 9,576,760,977,150,584 ZFC profiles.
With [local connectedness](../../content/theorems/locally-countable-locally-connected-implies-basically-disconnected.md)
they exclude rank 433 and remove another 763,506,082,180,152.

At rank 614 a [$G_\delta$ space with a σ-locally finite network](../../content/theorems/gdelta-space-sigma-locally-finite-network-implies-subparacompact.md)
is subparacompact. Intersecting network closures with closed pieces
of open sets gives the families needed for the order-one refinement
lemma. This removes 7,165,469,862,149,848 more ZFC profiles.

## Comparison on one base

The ZFC upper bound falls by **529,276,734,604,435,630 profiles
(12.0234%)**, from 4,402,043,892,168,034,405 to 3,872,767,157,563,598,775
on a common base. This measures the implications established during
the investigation, including consequences stronger than the target
triples. Of the 52 ranks excluded at the time of that comparison,
14 were already excluded on the comparison base without these
contributions. The other 38 are additional. The count with conditional clauses falls from
1,574,005,008,825,132,704 to 1,393,093,315,300,223,944.

We held unrelated changes fixed at `75da15626`. To reconstruct the
starting theory, omit the four implications of the first two
checkpoints and the auxiliary result `rothberger-gdelta-compact-subsets`
from that revision. Restoring the four clauses gives an equivalent
formula in both counting contexts, checked by SAT in both directions.
For each row of [impact.csv](impact.csv), count the models of the
current formula satisfying the indicated conjunction, then add its
negation before proceeding. This partitions the eliminated profiles
by the first implication they violate. Two clauses have zero marginal
effect. Each percentage uses the ZFC
bound just before the indicated checkpoint. The last column repeats
the marginal counts with the conditional clauses included. That
column describes a SAT calculation only. It makes no joint consistency
claim about the axioms.

| Checkpoint | ZFC removed | Share | ZFC remaining | Removed with conditional clauses |
| --- | ---: | ---: | ---: | ---: |
| 1 | 67,382,859,823,682,224 | 1.5307% | 4,334,661,032,344,352,181 | 10,242,380,204,118,638 |
| 2 | 114,847,464,714,402,600 | 2.6495% | 4,219,813,567,629,949,581 | 44,414,379,131,798,494 |
| 3 (remaining effect) | 43,058,216,694,967,406 | 1.0204% | 4,176,755,350,934,982,175 | 15,435,175,572,522,688 |
| 4 | 51,514,136,559,178,643 | 1.2334% | 4,125,241,214,375,803,532 | 17,669,115,104,844,102 |
| 5 | 57,354,538,809,106,322 | 1.3903% | 4,067,886,675,566,697,210 | 22,987,678,438,956,045 |
| 6 | 59,725,926,887,331,122 | 1.4682% | 4,008,160,748,679,366,088 | 16,664,135,103,248,566 |
| 7 | 85,807,548,122,995,901 | 2.1408% | 3,922,353,200,556,370,187 | 36,657,619,528,679,059 |
| 8 | 32,080,306,071,290,828 | 0.8179% | 3,890,272,894,485,079,359 | 11,601,261,313,976,580 |
| Final | 17,505,736,921,480,584 | 0.4500% | 3,872,767,157,563,598,775 | 5,239,949,126,764,588 |

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
