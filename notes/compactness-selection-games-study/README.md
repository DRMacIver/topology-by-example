# Compactness and selection games: a draft study

Started 22 December 2026. The [study](../../content/slices/compactness-selection-games.md) has 25
properties over T0 spaces and is meant to become a monograph. It is marked `in_progress`, so
publishing builds of the site leave it out.

## Why these properties

The selection games alone are too small a topic. With the usual compactness properties, 30
properties gave 1,307 candidates. Adding coherence, well-filteredness, closed retracts,
semiregularity (since left out) and k-spaces is what opens the gap. In 25,000 uniform samples of the ZFC bound on all
312 properties (at e3feb07a6), about two thirds had a projection to the original 27 properties without a known
example. That count let six properties pass to finite sums without proof (see below), so it
understates the share.

Nine of the properties, and the T0 hypothesis, are shared with *Non-Hausdorff Topology and Domain
Theory*. Strategically Rothberger and sober were left out because dropping them from a trial set
changed no count.

## State

| | |
| --- | ---: |
| Candidates allowed by the ZFC theorems | 8,272 |
| Realised in ZFC, with a replayed recipe | 4,301 |
| Without an example in ZFC | 3,971 |
| of these, realised under CH | 773 |
| realised under ◇ only | 664 |
| failing under the Miller principles | 1,320 |
| of these, realised under CH or ◇, hence independent | 763 |
| Gap | 0.94 bits |

The recipes are sums, products and other constructions on named spaces. Repeated recipe search on fixed values
soon gives nothing more. With the original 27 properties the count grew from 1,978 to 10,014 through new values and spaces, then through transfer laws for the
isolated-point extensions and the Alexandroff duplicate, and lastly through two binary operators,
`cocountable-extension` and `bernstein-extension`. `private-cocountable-extension` has laws but is not used in a recipe yet.

## Obligations

`obligations.py` lists short combinations that no recorded space or finite sum realises. Each asks for
a theorem or an example, and nothing here says which. The first count excludes candidates covered by
an earlier line, the second does not. The list below is for the 4,301 realised candidates on 26 December.

```text
  1194   1194  k1-space, k-menger, not sigma-compact
   615    840  rothberger, omega-menger, not omega-choose-groupable
   525    600  rothberger, omega-choose-groupable, not omega-rothberger
   360    480  menger, k-lindelof, not omega-menger
   288    288  core-compact, k-lindelof, not k1-space
   216    216  lindelof, core-compact, not k-lindelof
   148    292  closed-retracts, core-compact, not strongly-choquet
   120    480  menger, omega-choose-groupable, not omega-menger
   112    432  core-compact, k-menger, not strategically-k-menger
    45    240  k-rothberger, not omega-choose-groupable
    35    287  closed-retracts, core-compact, not k2-space
    26    252  core-compact, rothberger, not sigma-compact
    18    240  closed-retracts, k-menger, not omega-choose-groupable
    10     15  well-filtered, locally-compact, not k2-space
259 without any unrealised pair or triple left
```

## First batch of examples, formalised

The six longest lines of the first draft each have an example with a Lean proof. The new spaces, values and
transfers raised the realised count from 1,840 to 1,978 (this section counts the original 27 properties). An example realises only some of the candidates under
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
* `paired-moore`: $k_1$, $k_2$, nowhere locally compact (no longer needed), Baire.

General results proved on the way: a locally compact space times a $k_1$-space is $k_1$; closed retracts
pass to factors; retracts inherit strategies in the cover games and the strong Choquet game; the compact cover
games and the strong Choquet property hold for an Alexandroff duplicate exactly when they hold for the space.

## Leads, not yet proved

* **A separable variant of the Bernstein extension.** Attach private copies only over a countable dense set of $X$.
  This should make the extension k-Lindelöf when $X$ and $N$ are hemicompact or have countable k-networks. An
  estimate made at 9,699 realised candidates of the original study gave about 300 more.
* **Closed retracts.** The co-countable extension of $X$ does not have closed retracts if $X$ is a $T_1$ space with an
  isolated point and another point. Without the free copies, countable $T_1$ spaces with closed retracts should work.

## Is every k-Menger $k_1$-space σ-compact?

If ZFC is consistent, it does not prove it, since ◇ is consistent relative to ZFC. Under ◇ the catalogue has eight Lean-verified counterexamples among T₀ spaces: `ladder-fan`,
`tower-fan`, `ladder-fan-plus-cell-fan`, `luzin-ladder-set`, `coloured-ladder-fan`, `single-selection-fan`,
`labelled-ladders` and `escaping-strip`. The first four are Hausdorff, and the first three zero-dimensional. So the 1,194 candidates of the longest obligation cannot all be excluded by
one theorem. These spaces and sums with them realise 590 under ◇. The other 604 have no recorded example, even
under ◇. Some may follow from unknown values: ten for `labelled-ladders`, coherent and $k_2$ for `escaping-strip`,
and k-Rothberger for `coloured-ladder-fan`. The rest need further examples.

Whether ZFC proves that a counterexample exists is not settled here. What is known, all in `content/`:

* A counterexample is not strategically k-Menger, not first countable and has no σ-locally finite network.
* Assume the $P$-ideal dichotomy on the space. Then some sequence in a counterexample has compact traces that are not
  analytic (`compact-traces-analytic-dichotomy`), hence not countably generated.

So a model of the dichotomy in which all such traces are analytic would make the statement independent. No such model
is recorded, and none is claimed. All eight examples assume ◇. Informally, ◇ contradicts the dichotomy on $\omega_1$: the argument of
`stationary-escape-dichotomy` applies to the sets $R_\alpha$ of `ladder-fan`. That remark is not a recorded theorem.
A construction in ZFC would have to work where the dichotomy holds.

## Combinations that fail in the Miller model

The [Miller principles](../../content/axioms/miller-principles.md) exclude 1,320 candidates, so none of these has an example in
ZFC. An example under CH or ◇ makes such a candidate independent. The
condensed Luzin sets do this for most of those without groupable ω-subcovers, and 763 of the 1,320 are now
independent. The other 557 have no example under any axiom here. Several cases are listed below.

| Combination | Candidates |
| --- | ---: |
| Menger, not ω-Menger, with groupable ω-subcovers | 480 |
| $k_2$, k-Menger, not strategically Menger | 5 |
| $k_1$, k-Menger, not k-Rothberger | 3 |

The counts overlap, and the table is not a complete cover. For the first line, `special-luzin-set` and
`condensed-special-luzin-set` have only the groupable value unknown among the properties of the study (and Baire for the former). The argument for
the generic Luzin set needs ω-Menger, so it does not decide it. Whether a Menger space with groupable
ω-subcovers must be ω-Menger is not settled here.

```sh
uv run python -m topology_by_example.rows gaps compactness-selection-games --status cond_refuted_only
```

## Rothberger spaces that are not ω-Rothberger

These were 741 undecided candidates: no example under any axiom here, and not excluded by the Miller principles. Under CH `sum-luzin-set` and `sum-luzin-deletion` realise 231 of them, all without
groupable ω-subcovers. Sums of `sum-luzin-set` with the compactification with ranked labels give four further examples under CH.
Of the candidates not excluded by the Miller principles, 504 still have no example: 360 with groupable ω-subcovers, all ω-Menger, and 144 without, of which 125 are ω-Menger.

- σ-compact and, more generally, strategically Menger examples are excluded by the recorded theorems.
- *With groupable ω-subcovers.* A sketch, not checked in Lean, suggests that a zero-dimensional Lindelöf Rothberger space with groupable
  ω-subcovers is ω-Rothberger: bound the covers of $X^2$ by finite families of boxes, refine these to clopen partitions of $X$, and
  select on one factor first, grouped into blocks. The refinement to partitions is what fails for a space that is not regular. An example must then
  be non-regular. One place to look is the $T_0$ space of a filter on $\mathbb N$ with the topology generated by the sets
  $\{x:n\in x\}$: the square of a Rothberger filter is Rothberger, but the product of two filters need not behave as well.
- *Without groupable ω-subcovers.* The 144 left need other properties, such as $k_1$, strongly Choquet or k-Menger, in combinations that sums
  and products with the two spaces do not give.

Countable deletions preserve the Rothberger, ω-Menger and ω-Rothberger properties of second countable $T_1$ spaces, so every new
example of this kind among separable metrizable spaces gives a second one with finite compact sets.

## Fans under ◇

Three constructions account for the 542 combinations added after the Luzin sets. All of them need ◇.

- `luzin-ladder-set` is a $T_2$ $k$-space on ℚ and a Luzin set. It is k-Rothberger and ω-Rothberger but has no groupable
  ω-subcovers.
- `cell-fan` is a countable $T_2$ fan that is k-Menger but not k-Rothberger. The number of members needed grows along
  the sequence of covers, so single selections fail.
- `ladder-fan-plus-cell-fan` is also k-Menger. This is not automatic, since we have no proof that sums of two k-Menger spaces
  are k-Menger. Here it holds because the compact sets of `ladder-fan` are *captured*
  (`captured-compact-sets-sum-k-menger`), a condition that also covers k-Lindelöf summands.

Open directions, with the number of combinations that each space would settle together with sums, by simulation:

- Rothberger, ω-Menger and groupable, but not ω-Rothberger: no example is known, and nothing refutes the 360 candidates. (The other 240
  that are Rothberger and groupable but not ω-Rothberger are not ω-Menger, and fail under the Miller principles.)
  Up to 599. A zero-dimensional example seems impossible by an informal argument that has not been written out or
  checked. A Hausdorff example would then have to be nonregular.
- Groupable and k-Rothberger but not strategically Menger, Hausdorff and compactly generated: up to 236. The difficulty is to find
  ladders converging to a point through labels that all grow fast enough from the same place on.
- The sum of `luzin-ladder-set` and `cell-fan` would need one recursion for both. Whether the present sum is k-Menger is
  not known.

## Core-compact Lindelöf spaces outside $k_1$

There are 360 candidates that are core-compact and Lindelöf but not $k_1$, and none has an example. `lift-hull` has these three
properties in ZFC. It is also neither σ-compact nor Rothberger. Its values for `closed-retracts` and `k-lindelof` are
unknown. In a simulation, recording any choice of these two values realised 7 candidates, and recording only the
σ-compact and Rothberger values realised none. So this space settles little of the group.

- A σ-compact or Rothberger example has to be a different space. In `lift-hull` the hull of a
  first-kind generator is closed and maps onto the Cantor space, so changing the maximal family does not help.
- `countable-branch-space` is countable and core-compact. Its $k_1$ value is unknown, and may
  depend on the choice of branches. A sequence of points at one height, with odd last coordinates, meets each branch in a finite set, so
  it converges to every point above that height.
- The proof that strategically k-Menger $k_1$-spaces are σ-compact does not directly give hemicompactness. With compact
  sets $K_\alpha$ in place of the points $x_\alpha$, a compact set still contains only finitely many $K_\alpha$, but the $k_1$ property
  no longer gives closed unions. The question of single selections under the strategic hypothesis is settled below for this study.

## Compact covers on $k_1$-spaces, 26 December 2026

At `ea9e684ce` there were 150 candidates with the $k_1$ property and a
winning strategy for finite choices from $k$-covers but no single selections.
The [Hausdorff theorem](../../content/theorems/k1-t2-strategic-k-menger-strategic-k-rothberger.md)
excludes the six Hausdorff cases. All 144 others have ZFC witnesses.
The test `test_single_choices_on_strategically_k_menger_k1_spaces`
checks this against the study, including the absence of Hausdorff cases.

The [fan of Bernstein cells](../../content/spaces/bernstein-cell-fan/index.md)
uses a copy of a compact cell in each position of a growing finite row, with
columns distinguished by leaves. Its compact sets are closed. The
separation by finite and single choices is related to Deklan Webster's
cofinite-row solutions of TBE-OP-11274 and TBE-OP-11277 and to the
[cell fan](../../content/spaces/cell-fan/index.md). The
[compactification with ranked labels](../../content/spaces/ranked-block-compactification/index.md)
lets the compact Hausdorff tests fail while retaining scatteredness.
The argument for failure of semiregularity works for the original
[compactification with injective labels](../../content/spaces/compact-injective-mad/semiregular.md)
as well.

With finite sums these examples supply 482 further ZFC profiles,
including 203 previously witnessed only under diamond. There are also
26 additional CH witnesses and 168 additional diamond witnesses.
Of the new conditional witnesses, 105 match exclusions under the Miller
principles. The number of profiles with neither a witness nor a
conditional exclusion falls from 2,351 to 1,977. The 3,208 profiles
still open in ZFC include 674 with a conditional witness alone and
557 with a conditional exclusion alone.

## Pruning, 22 December 2026

The study first had 27 properties, with nowhere locally compact and semiregular. At 10,014 realised combinations in
ZFC it could no longer get under the cap of 10,000 candidates. The owner chose to leave those two out. That keeps
every selection property and the joint study of the two kinds of game. The projections compared were:

| Properties left out | Left | Candidates | Realised | Undecided |
| --- | ---: | ---: | ---: | ---: |
| none | 27 | 29,896 | 10,014 | 19,882 |
| nowhere locally compact | 26 | 16,519 | 7,421 | 9,098 |
| **nowhere locally compact, semiregular** | 25 | 8,278 | 3,819 | 4,459 |
| nowhere locally compact, semiregular, closed retracts | 24 | 5,748 | 2,797 | 2,951 |
| nowhere locally compact, groupable, k-Rothberger | 24 | 9,835 | 5,944 | 3,891 |
| the four $k$-cover properties, coherent (point games) | 22 | 5,576 | 2,912 | 2,664 |
| the six point-cover properties ($k$-games) | 21 | 8,134 | 3,544 | 4,590 |

For the original list of obligations at that point, excluding every combination would have left 4,185
candidates. Already 5,265 candidates had witnesses in ZFC or under CH or ◇, so this was impossible assuming
the consistency of ZFC.

## Order of work

1. Work through the remaining obligations, looking for a literature answer first.
2. Rerun `obligations.py` after each batch, since the greedy order changes.
3. Remove `in_progress` once there is a draft in `monographs/wip/`. The study is now under the cap of 10,000
   candidates (`STUDY_ROW_CAP` in `scoring.py`). The site expects a monograph for each published study,
   and the bounds snapshot starts to track the study at that point.

## Commands

```sh
uv run python -m topology_by_example.study_replay compactness-selection-games
uv run python notes/compactness-selection-games-study/obligations.py 25
uv run tools/study_update.py --spec notes/compactness-selection-games-study/study.yaml \
  --output-dir work/study-update/csg --limit 40000 --search-steps 1 --seconds 120
```

This note was written by Claude (Anthropic's AI model) and updated by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
