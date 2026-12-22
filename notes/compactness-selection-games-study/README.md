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
| Candidates allowed by the ZFC theorems | 29,896 |
| Realised in ZFC, with a replayed recipe | 10,014 |
| Undecided | 19,882 |
| Gap | 1.58 bits |

The recipes are sums, products and other constructions on named spaces. Repeated recipe search on fixed values
soon gives nothing more. The count grew from 1,978 through new values and spaces, then through transfer laws for the
isolated-point extensions and the Alexandroff duplicate, and lastly through two binary operators,
`cocountable-extension` and `bernstein-extension`. `private-cocountable-extension` has laws but is not used in a recipe yet.

## Obligations

`obligations.py` lists short combinations that no recorded space or finite sum realises. Each asks for
a theorem or an example, and nothing here says which. The first count excludes candidates covered by
an earlier line, the second does not. The list below is for the 10,014 realised candidates.

```text
  4468   4468  k1-space, k-menger, not sigma-compact
  2244   3066  rothberger, omega-menger, not omega-choose-groupable
  1916   2190  rothberger, omega-choose-groupable, not omega-rothberger
  1692   2348  closed-retracts, nowhere-locally-compact, not well-filtered
  1296   1836  menger, k-lindelof, not omega-menger
  1208   3836  k1-space, k-menger, not k-rothberger
   896   1056  core-compact, k-lindelof, not k1-space
   672    792  lindelof, core-compact, not k-lindelof
   444   1836  menger, omega-choose-groupable, not omega-menger
   272    597  kc-space, k1-space, not k2-space
   256    964  closed-retracts, core-compact, not strongly-choquet
   192   1584  core-compact, k-menger, not strategically-k-menger
   168    918  k-rothberger, not omega-choose-groupable
    88    840  core-compact, rothberger, not sigma-compact
    72    108  core-compact, nowhere-locally-compact, not lindelof
    66    954  closed-retracts, core-compact, not k2-space
    60    906  closed-retracts, k-menger, not omega-choose-groupable
    20     30  well-filtered, locally-compact, not k2-space
3852 without any unrealised pair or triple left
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

* **A separable variant of the Bernstein extension.** Attach private copies only over a countable dense set of $X$.
  This should make the extension k-Lindelöf when $X$ and $N$ are hemicompact or have countable k-networks. An
  estimate made at 9,699 realised candidates gave about 300 more.
* **k-Menger $k_1$-spaces that are not σ-compact** are the longest obligation.
* **Not well-filtered, σ-compact or k-Menger, strongly Choquet and nowhere locally compact spaces.** The
  cube constructions are sober, so another idea is needed.
* **Closed retracts.** The co-countable extension of $X$ does not have closed retracts if $X$ is a $T_1$ space with an
  isolated point and another point. Without the free copies, countable $T_1$ spaces with closed retracts should work.

## Whether to prune or split

The 10,014 realised combinations hold in ZFC, so no theorem can bring the 27 properties below that number of
candidates, and the study cannot get under the cap of 10,000 as it stands. If every combination ranked by
`obligations.py` (18 pairs and triples) were excluded by a theorem, 13,866 candidates would remain.

Projections of the present candidates and realised combinations, on 22 December 2026:

| Properties left out | Left | Candidates | Realised | Undecided |
| --- | ---: | ---: | ---: | ---: |
| none | 27 | 29,896 | 10,014 | 19,882 |
| nowhere locally compact | 26 | 16,519 | 7,421 | 9,098 |
| nowhere locally compact, semiregular | 25 | 8,278 | 3,819 | 4,459 |
| nowhere locally compact, semiregular, closed retracts | 24 | 5,748 | 2,797 | 2,951 |
| nowhere locally compact, groupable, k-Rothberger | 24 | 9,835 | 5,944 | 3,891 |
| the four $k$-cover properties, coherent (point games) | 22 | 5,576 | 2,912 | 2,664 |
| the six point-cover properties ($k$-games) | 21 | 8,134 | 3,544 | 4,590 |

Leaving out nowhere locally compact and semiregular keeps every selection property and every compactness property,
and the joint study of the two kinds of game. No single property can be left out to get below 10,000. The decision
is the owner's.

In each of these projections that keeps $k$-Menger, $k_1$ and σ-compact, whether a $k$-Menger $k_1$-space must be
σ-compact is the first or second most valuable question.

## Order of work

1. Work through the remaining obligations, looking for a literature answer first.
2. Rerun `obligations.py` after each batch, since the greedy order changes.
3. Remove `in_progress` once there are fewer than 10,000 candidates (`STUDY_ROW_CAP` in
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
