# Compactness and selection games: a draft study

Started 22 December 2026. The [study](../../content/slices/compactness-selection-games.md) has 27
properties over T0 spaces and is meant to become a monograph. It is marked `in_progress`, so
publishing builds of the site leave it out.

## Why these properties

The selection games alone are too small a topic. With the usual compactness properties, 30
properties gave 1,307 candidates. Adding coherence, well-filteredness, closed retracts,
semiregularity and k-spaces is what opens the gap. In 25,000 uniform samples of the ZFC bound on all
312 properties (at e3feb07a6), about two thirds had a projection to this study without a known
example. That count let six properties pass to finite sums without proof (see below), so it
understates the share.

Nine of the properties, and the T0 hypothesis, are shared with *Non-Hausdorff Topology and Domain
Theory*. Strategically Rothberger and sober were left out because dropping them from a trial set
changed no count.

## State

| | |
| --- | ---: |
| Candidates allowed by the ZFC theorems | 29,998 |
| Realised in ZFC, with a replayed recipe | 1,978 |
| Undecided | 28,020 |
| Gap | 3.92 bits |

The recipes come from named and compound spaces and their finite sums, and from a bounded operator
search (about 293,000 evaluations at the first draft), which contributed only four profiles. More recipe search is unlikely to
help much. The study needs values, theorems and new spaces.

## Obligations

`obligations.py` lists short combinations that no recorded space or finite sum realises. Each asks for
a theorem or an example, and nothing here says which. The first count excludes candidates covered by
an earlier line, the second does not. Together these 25 lines cover all but 2,400 of the undecided
candidates.

```text
  8500   8500  omega-menger, not kc-space, not strategically-menger
  5024   5024  strategically-menger, k-menger, not strategically-k-menger
  2448   5440  omega-choose-groupable, not strategically-menger, not strongly-choquet
  1788   3268  nowhere-locally-compact, menger, not k-lindelof
  1742   3714  k-lindelof, not omega-rothberger, not omega-choose-groupable
  1290   3420  closed-retracts, baire, not well-filtered
   760   2084  sigma-compact, k-menger, not k-rothberger
   648   3600  menger, not nowhere-locally-compact, not omega-choose-groupable
   592   2148  semiregular, strongly-choquet, not well-filtered
   549   4032  closed-retracts, rothberger, not kc-space
   363   1958  omega-choose-groupable, not k2-space, not omega-menger
   336   1056  core-compact, k-lindelof, not k1-space
   276   3848  closed-retracts, nowhere-locally-compact, not kc-space
   264    792  lindelof, core-compact, not k-lindelof
   224   3972  closed-retracts, omega-menger, not strategically-menger
   115   3492  rothberger, k-menger, not k-rothberger
   114    598  kc-space, k1-space, not k2-space
   112   2381  closed-retracts, not kc-space, not omega-choose-groupable
    82   2296  k1-space, menger, not omega-menger
    76   2676  closed-retracts, strongly-choquet, not kc-space
    72    840  core-compact, rothberger, not sigma-compact
    66   3026  semiregular, k-menger, not k-rothberger
    61   2650  coherent, closed-retracts, not well-filtered
    60    108  core-compact, nowhere-locally-compact, not lindelof
    58     70  well-filtered, locally-compact, not strongly-choquet
2400 without any unrealised pair or triple left
```

## First batch of examples, formalised

The six longest lines of the first draft each have an example with a Lean proof. The new spaces, values and
transfers raised the realised count from 1,840 to 1,978. An example realises only some of the candidates under
its line, so most of each line remains, now listed under a longer combination.

| Combination | Example | Row |
| --- | --- | --- |
| ω-Menger, not Hausdorff, not strategically Menger | `ordinal-threshold`, `menger-filter` | complete; 6 missing |
| k-Menger, groupable, not strategically k-Menger | `ordinal-threshold` | complete |
| Menger, not ω-Menger | `paired-moore` (Tychonoff) | 4 missing |
| Closed retracts, nowhere locally compact, not Hausdorff | `rational-rows` | complete |
| Semiregular, core-compact, not locally compact | `duplicate-hofmann-lawson-space` | complete |
| Nowhere locally compact, $k_1$, not $k_2$ | `cofinite-right-ray-omega-one-plus-one-times-rationals` | complete |

An incomplete row is not a witness. The missing values are:

* `menger-filter`: closed retracts, Rothberger, ω-Rothberger, k-Rothberger, Baire, strongly Choquet;
* `paired-moore`: $k_1$, $k_2$, nowhere locally compact, Baire.

General results proved on the way: a locally compact space times a $k_1$-space is $k_1$; closed retracts
pass to factors; retracts inherit strategies in the cover games and the strong Choquet game; the compact cover
games and the strong Choquet property hold for an Alexandroff duplicate exactly when they hold for the space.

## Leads, not yet proved

* **Hausdorff, ω-Menger, not strategically Menger.** The set of `hurewicz-finite-power-real-example`
  should do, as all its finite powers are Menger. It has no space page.
* **Semiregular, strongly Choquet, not well-filtered.** Given a T0 space $Y$, add isolated points
  $Y\times\mathbb N$, with basic neighbourhoods $U\cup((U\times\mathbb N)\setminus F)$ for $U$ open in $Y$ and $F$
  finite. With $Y$ = `cofinite-reals` this should be an example. The Alexandroff duplicate is not semiregular
  here, since the closure of a cofinite cylinder contains neighbourhoods of the omitted points.
* **`menger-non-sigma-compact-real-set-size-d`** has no recorded value for ω-Menger, Rothberger,
  ω-Rothberger, groupable ω-subcovers, Baire or nowhere locally compact. Replacing the set $A$ by
  $A\times\mathbb Q$ makes it nowhere locally compact and not Baire.
* **Sums.** ω-Menger, ω-Rothberger, groupable ω-subcovers, k-Lindelöf, k-Menger and k-Rothberger are not
  known here to pass to finite sums. An early estimate assuming that all six do had 2,602 realised
  candidates. The general statements may well fail. For the three k-properties a compact summand should be
  harmless, and for ω-Menger a σ-compact one. The rationals show that a σ-compact summand can destroy
  k-Menger.

## Order of work

1. Settle the missing values of `menger-filter` and `paired-moore`, formalise the remaining leads and
   rerun the search.
2. Work through the remaining obligations, looking for a literature answer first.
3. Rerun `obligations.py` after each batch, since the greedy order changes.
4. Remove `in_progress` once there are fewer than 10,000 candidates (`STUDY_ROW_CAP` in
   `scoring.py`) and a draft in `monographs/wip/`. The site expects a monograph for each published study,
   and the bounds snapshot starts to track the study at that point.

## Commands

```sh
uv run python -m topology_by_example.study_replay compactness-selection-games
uv run python notes/compactness-selection-games-study/obligations.py 25
uv run tools/study_update.py --spec notes/compactness-selection-games-study/study.yaml \
  --output-dir work/study-update/csg --limit 40000 --search-steps 1 --seconds 120
```

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
