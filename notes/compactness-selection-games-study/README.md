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
| Realised in ZFC, with a replayed recipe | 1,840 |
| Undecided | 28,158 |
| Gap | 4.03 bits |

The recipes come from named and compound spaces and their finite sums, and from a bounded operator
search (about 293,000 evaluations), which contributed only four profiles. More recipe search is unlikely to
help much. The study needs values, theorems and new spaces.

## Obligations

`obligations.py` lists short combinations that no recorded space or finite sum realises. Each asks for
a theorem or an example, and nothing here says which. The first count excludes candidates covered by
an earlier line, the second does not. Together these 25 lines cover all but 1,842 of the undecided
candidates.

```text
  9500   9500  omega-menger, not t2, not strategically-menger
  5132   7298  omega-choose-groupable, k-menger, not strategically-k-menger
  3672   3672  menger, not omega-menger
  1604   4636  closed-retracts, nowhere-locally-compact, not t2
   962   1812  semiregular, core-compact, not locally-compact
   828   4276  k1-space, nowhere-locally-compact, not k2-space
   708   3420  closed-retracts, baire, not well-filtered
   600    912  omega-choose-groupable, not t2, not menger
   594   2084  sigma-compact, k-menger, not k-rothberger
   490   3268  nowhere-locally-compact, menger, not k-lindelof
   436   3714  k-lindelof, not omega-rothberger, not omega-choose-groupable
   336   4032  closed-retracts, rothberger, not kc-space
   264   2148  semiregular, strongly-choquet, not well-filtered
   200   1056  core-compact, k-lindelof, not k1-space
   196    472  t2, omega-menger, not strategically-menger
   156    792  lindelof, core-compact, not k-lindelof
   106   2381  closed-retracts, not kc-space, not omega-choose-groupable
   102   3026  semiregular, k-menger, not k-rothberger
    84    598  kc-space, k1-space, not k2-space
    72   1112  core-compact, nowhere-locally-compact, not closed-retracts
    70   2676  closed-retracts, strongly-choquet, not kc-space
    61   3492  rothberger, k-menger, not k-rothberger
    58     70  well-filtered, locally-compact, not strongly-choquet
    53   2650  coherent, closed-retracts, not well-filtered
    32    640  omega-choose-groupable, not menger, not strongly-choquet
1842 without any unrealised pair or triple left
```

## Leads, not yet proved

These are informal arguments awaiting a Lean proof. None is recorded in `content/`.

* **`menger-filter`** (ω-Menger, not strategically Menger) has no separation values. It is T1, since
  $[\emptyset]\setminus\{A\}$ is open. If $[t]$ is uncountable for every finite $t$, any two
  nonempty open sets meet, so it is not Hausdorff. It would then be an example for the first line.
* **`ordinal-threshold`** (ω-Rothberger, not strategically Menger, KC). Its isolated points are dense,
  so it is Baire and not nowhere locally compact. Some $n$ has $A(\alpha,n)$ nonempty for every
  $\alpha$. Since $A(\alpha,n)\subseteq A(\alpha,m)$ for $n\le m$, the points $p_n$ and $p_m$
  cannot be separated and the space is not Hausdorff. It is another example for the first line.
* **`menger-non-sigma-compact-real-set-size-d`** lacks ω-Menger, Rothberger, ω-Rothberger, groupable
  ω-subcovers, Baire and nowhere locally compact. A particular choice of the set should settle several.
* **Sums.** ω-Menger, ω-Rothberger, groupable ω-subcovers, k-Lindelöf, k-Menger and k-Rothberger are not
  known here to pass to finite sums. If all six did, about 800 more candidates would be realised. The
  general statements may well fail, so also consider sums with a compact or σ-compact summand.

## Order of work

1. Prove the missing values above and rerun the search.
2. Settle the obligations from the top, looking for a literature answer first.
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
