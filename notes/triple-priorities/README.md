# Which 1,000 triples to investigate?

[Ranked targets and pair witnesses](triples.csv) · inputs at `5fac2c6ac` · 305 properties

**Follow-up.** The [investigation](investigation.md) records work on all 1,000 ranks.
See [status.csv](status.csv) for outcomes and bounty IDs and [impact.csv](impact.csv)
for exact counts by implication. The ranking below uses the original snapshot.

**Start with the first 100.** In the working scenario they deliver about half
the expected reduction of the whole list. The 1,000 rows use 202 distinct
properties. Each row asks whether one space can
have all three signs. A tilde negates the following property. Every pair has
a named unconditional witness. No triple has a witness in the search described
below, and no selected triple implies another under the ZFC SAT theory.
These are research leads. The calculation adds no results to the library.

| Rank | Question to try proving | ZFC share if excluded | Share of the stricter bound | Least pair support | One unknown |
| ---: | --- | ---: | ---: | ---: | ---: |
| 1 | Is every Lindelöf paracompact space strongly paracompact? | 11.68% | 11.76% | 163 | 17 |
| 2 | Is every semi-Hausdorff $LC^1$ space locally arc connected? | 6.74% | 5.08% | 158 | 1 |
| 3 | Is every nowhere locally compact $k_1$-space a $k_2$-space? | 8.38% | 9.10% | 44 | 1 |
| 4 | Is every $k_2$-space with closed retracts a $k_3$-space? | 4.77% | 3.45% | 106 | 0 |
| 5 | Is every $T_1$ $LC^1$ space locally injectively path connected? | 4.72% | 3.34% | 137 | 3 |

The first question uses [paracompactness without Hausdorffness](../../content/properties/paracompact.md).
The [regular case](../../content/theorems/regular-lindelof-implies-strongly-paracompact.md)
is already in the theory. A counterexample would have to evade that argument.
For rank 2, check [$LC^1$](../../content/properties/lc-one.md) on the
[interval with absorbing tails](../../content/spaces/interval-with-absorbing-tails-xq/index.md)
first. Rank 4 looks particularly good for proof work. No named space has two
of its signs with the third undecided. There are 307 targets with this feature.
Filtering the CSV to `one_unknown = 0` and `min_pair_support >= 20` gives 61
well-supported targets. At the other extreme, 147 targets have a pair seen
on only one named profile.

## What a percentage measures

I used the two all-property formulas in [profile_dag.py](../../src/topology_by_example/profile_dag.py)
with the same weight on each **fraction** removed. This targets reductions
of the counts directly. The project's scoring system averages logarithms.
An unconditional exclusion of $a,b,c$ adds the clause $\neg a\lor\neg b\lor\neg c$.
A witness gets zero credit in this experiment. The effect of proving a
stronger theorem or discovering other facts in the process is outside the model.

| Full-profile bound | Current exact count | Exact count matching rank 1 |
| --- | ---: | ---: |
| Lean-status ZFC implications and induced clauses, $U_{\mathrm{ZFC}}$ | 8,686,263,799,689,176,990 | 1,014,479,733,083,981,896 |
| Also requiring the profile to survive the conditional clauses, $U_{\mathrm{cons}}$ | 2,897,591,698,679,297,536 | 340,746,744,619,785,906 |

The table above uses exact pyganak counts. The CSV consistently uses
held-out estimates, including for rank 1. The stricter count tests a
**complete** profile against each context. A conditional witness is checked
under its own assumptions. We never infer a ZFC contradiction by combining
incompatible assumptions.

## Historical check

I trained on changes between `85a400e97` and `6e90a6575` and ranked gaps at
the second revision. Of 365,403 candidates with appreciable ZFC model frequency,
1,077 subsequently became ZFC-infeasible by `5fac2c6ac`. For each method I
blocked just its later exclusions in the earlier formula and measured the
**union** removed, counting each full profile only once.

| First 1,000 ordered by | Later excluded | Later witnessed | Still undecided | Earlier ZFC count removed |
| --- | ---: | ---: | ---: | ---: |
| Model frequency | 0 | 341 | 659 | 0% |
| Exclusion score | 87 | 8 | 905 | 14.79% |
| Score times frequency | 6 | 49 | 945 | 14.21% |
| Adjusted score times frequency | 49 | 110 | 841 | 14.60% |
| Adjusted score with overlap and redundancy checks | 27 | 100 | 873 | 28.94% |

The last line reduced 43,448,424,228,365,754,661 to 30,875,743,587,873,281,906
by exact recount. The corresponding estimate on 100,000 separate draws was
28.89%. The other percentages use the same draws. Ranking for this comparison uses
only the named profiles and ZFC formula available at the earlier date. The current
search has more witness screens and optimizes both bounds.

This is a retrospective comparison. I tried several discounts and support
thresholds on this interval. It therefore gives an indication of the value
of accounting for overlap, with no independent estimate of future performance.
The exclusions can be consequences of a small number of later theorems.
The 873 undecided triples had unknown outcomes and earned zero in the replay.

## How much might be removed now?

| Prefix | Working ZFC reduction | Working stricter reduction |
| ---: | ---: | ---: |
| 10 | 2.93% | 2.59% |
| 100 | 8.98% | 8.46% |
| 250 | 12.86% | 12.12% |
| 500 | 16.05% | 15.15% |
| 1,000 | 19.02% | 17.91% |

**Treat these as scenarios.** The classifier learns which way a historical
gap went *among gaps that got answers*. Which questions received attention
is highly selective. For a working weight I multiplied the adjusted score by
0.10, roughly allowing one in ten opportunities to pay off at the historical
conditional rate. This gives a total weight of 16.55 exclusions. Scaling by
0.035 or 0.20 instead gives 7.44% or 32.65% for ZFC and 6.98% or 30.94% for
the stricter count on the same list. The spread reflects the weighting choice. It has no statistical
confidence level. Even in the historical replay the working model
predicted 47.03% against the observed 28.94%. Nearby problems often share
a construction or proof, so independence can overstate the benefit.

## Selection and CSV fields

1. **Find gaps.** Of 37,458,880 signed triples, taking those with all three pairs witnessed
   but no joint witness among the 2,362 named profiles gave 1,352,087 gaps
   before the SAT screen. Unknown entries supply neither sign.
2. **Estimate impact.** For each formula I drew 200,000 uniform models.
   [The sampler](sample.cpp) counts a relaxation keeping clauses of width at
   most three after SAT simplification. It draws branches in proportion to
   completion counts, fills free bits fairly, then rejects rows violating any
   remaining clause. Conditioning a uniform draw on acceptance gives a
   uniform draw from the full formula. I checked every accepted row against
   the original clauses. At least 50 hits across the two 32,768-row selection
   samples left 321,216 candidates. Each CSV `zfc_pct` and `cons_pct` uses the
   remaining 167,232 draws per formula. Zero hits can occur for a very small
   positive share. Sampling error for a fixed 10% share is about 0.073
   percentage points (one standard error).
3. **Screen existing answers.** I used the [pair audit](../pair-completion/README.md),
   signed catalogue answers, 6,575 extra unconditional recipes, conditional
   profiles and recipes in separate contexts, profile generators, and the
   [sampling ledger](../sat-sampling/ledger.jsonl). I also propagated transfer
   clauses through one application of unary operators and all ordered pairs
   of 2,239 named ZFC inputs under sum, product, wedge and pointwise function
   space. I required compatibility with the stricter formula and additional
   exclusion screens, and ZFC witnesses for all pairs. This left 65,009
   candidates. The search is bounded. Further constructions and results
   outside the indexed evidence may settle some of them.
4. **Withhold likely counterexamples.** I removed 260 more leads as a judgment
   call. These include guesses about first countability and paths on
   [descending circles](../../content/spaces/descending-circles/index.md),
   local contractions on the [antipodal quotient](../../content/spaces/antipodal-sequences/index.md),
   and the [three-arm example](../sat-sampling/ten-triples.md). I also avoided
   a small group of purely algebraic topology combinations, Baire with failure
   of strong Choquet, and certain $k$-cover games with a nontrivial convergent
   sequence. Classifying spaces and adjoining a compact summand suggest
   possible witnesses. The exact filters are in `informal_leads` and `keep`
   in [rank.py](rank.py). These guesses never enter the counted theory.
5. **Estimate exclusion tendency.** The two historical intervals supplied
   16,010 later ZFC exclusions and 156,818 later named witnesses. A gradient
   boosted tree classifier uses signed frequencies, pair associations, missing
   values, clause neighbourhoods and SAT frequencies, all computed at the
   start of each interval. The raw `exclusion_score` cutoff of 0.10 left
   17,179 candidates. I softened the influence of thinly supported pairs
   by multiplying by $n/(n+20)$ for `adjusted_score`, where $n$ is the smallest
   of the three named pair counts (`min_pair_support`). Neither score is a
   calibrated probability. `one_unknown` counts named profiles that have two
   requested signs and leave the third unknown. `ab`, `ac`, `bc` identify
   unconditional witnesses for the corresponding columns, including facts
   available by the pair audit.
6. **Choose the set.** Start each sampled model with weight one. For a triple
   of working weight $w$, take $w$ times the remaining mass of matching
   models, averaging the two fractions equally. Halve this priority for each
   previous use of a shared signed pair. Skip any triple implying or implied
   by a previous choice under ZFC, checked by SAT. Select the highest priority
   left and multiply the weight of its matching models by $1-w$. Repeating
   gives the `rank` order. This greedy heuristic has no claim to global
   optimality. The two `marginal_pp` columns report incremental percentage
   points in the working scenario on held-out models, before the pair
   penalty. They can be summed over a prefix. Standalone shares cannot.

## Reproduction

Use the content and package at `5fac2c6ac` with both earlier commits available
in Git. Run from the root. [Preparation](prepare.py) writes scratch data to
`work/triples/` and uses a C++17 compiler with 128-bit integers. The ranking
step writes `work/triples/triples.csv`. Leave off `--exact` for a faster run
without the separate exact counts. The random streams were generated with
GCC 14.2 and libstdc++ on Linux.

```sh
uv run python notes/triple-priorities/prepare.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 uv run --no-project --python 3.12 \
  --with numpy==2.3.5 --with scikit-learn==1.8.0 \
  --with python-sat==1.9.dev25 --with pyganak==2.10.1 \
  python notes/triple-priorities/rank.py --exact
cmp work/triples/triples.csv notes/triple-priorities/triples.csv
```

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
