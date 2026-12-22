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
an earlier line, the second does not. Together these 25 lines cover all but 1,866 of the undecided
candidates.

```text
9500   9500  omega-menger, not t2, not strategically-menger
  5132   7298  omega-choose-groupable, k-menger, not strategically-k-menger
  3672   3672  menger, not omega-menger
  1604   4636  closed-retracts, nowhere-locally-compact, not t2
   962   1812  semiregular, core-compact, not locally-compact
   828   4276  k1-space, nowhere-locally-compact, not k2-space
   708   3420  closed-retracts, baire, not well-filtered
   594   2084  sigma-compact, k-menger, not k-rothberger
   570   2434  nowhere-locally-compact, omega-choose-groupable, not k-lindelof
   440   5440  omega-choose-groupable, not strategically-menger, not strongly-choquet
   436   3714  k-lindelof, not omega-rothberger, not omega-choose-groupable
   336   4032  closed-retracts, rothberger, not kc-space
   296   2148  semiregular, strongly-choquet, not well-filtered
   200   1056  core-compact, k-lindelof, not k1-space
   156    792  lindelof, core-compact, not k-lindelof
   152    472  t2, omega-menger, not strategically-menger
   116   2676  closed-retracts, strongly-choquet, not kc-space
   100   3026  semiregular, k-menger, not k-rothberger
    88    598  kc-space, k1-space, not k2-space
    82   2381  closed-retracts, not kc-space, not omega-choose-groupable
    76    672  omega-choose-groupable, not k2-space, not menger
    72   1112  core-compact, nowhere-locally-compact, not closed-retracts
    61   3492  rothberger, k-menger, not k-rothberger
    58     70  well-filtered, locally-compact, not strongly-choquet
    53   2650  coherent, closed-retracts, not well-filtered
1866 without any unrealised pair or triple left
```

## Leads, not yet proved

These are informal arguments awaiting a Lean proof, most of them from an independent check of the study
page. None is recorded in `content/`. Together they give an example for each of the first six lines above.
One example realises only some of the candidates under its line.

1. **ω-Menger, not Hausdorff, not strategically Menger.** Two recorded spaces qualify.
   * `menger-filter`. It is T1, since $[\emptyset]\setminus\{A\}$ is open. The gap property gives a member
     $A$ of the filter with infinite complement, and all supersets of $A\cup t$ lie in the filter, so
     $[t]$ has size continuum for each finite $t$. Hence $[s]\setminus D$ and $[t]\setminus D'$ meet, and
     the space is not Hausdorff. It is also KC, nowhere locally compact and not semiregular.
   * `ordinal-threshold`. Some $n$ has $A(\alpha,n)$ nonempty for every $\alpha$. Since
     $A(\alpha,n)\subseteq A(\alpha,m)$ for $n\le m$, the points $p_n$ and $p_m$ cannot be separated.
     Its isolated points are dense, so it is Baire and not nowhere locally compact. It is also
     strongly Choquet, by answering with a basic neighbourhood.
2. **k-Menger, groupable, not strategically k-Menger.** `ordinal-threshold` again, where only
   groupability is unrecorded. Let $\mathcal U$ be an ω-cover. For finite $D$ and $n\in\mathbb N$ choose
   $U(D,n)\in\mathcal U$ containing $D\cup\{p_n\}$, and $\alpha(D)$ with $A(\alpha(D),n)\subseteq U(D,n)$
   for all $n$. Close off to get $b<\omega_1$ with $\alpha(D)<b$ for each finite
   $D\subseteq E=\{p_n\}_n\cup\{x_\beta:\beta<b\}$. Let $D_n$ be the first $n$ points of $E$, choose
   $m_n\ge\max(n,e_b(\alpha(D_n)))$ and put $V_n=U(D_n,m_n)$. Points of $E$ lie in $V_n$ eventually,
   $x_b$ lies in every $V_n$ (take $\gamma=\alpha(D_n)$), and for $\beta>b$ so does $x_\beta$ once
   $n\ge e_\beta(b)$ (take $\gamma=b$). So each finite set lies in all but finitely many $V_n$, and
   `gamma-subcovers-imply-omega-choose-groupable` applies. The recorded examples `ladder-fan`,
   `tower-fan` and four others need extra axioms.
3. **Menger, not ω-Menger.** `paired-moore` is Rothberger and not ω-Lindelöf. It has no recorded
   separation value, so T0 is missing. The check expects it to be Tychonoff.
4. **Closed retracts, nowhere locally compact, not Hausdorff.** For $n\ge1$ let
   $s_{n,k}\in\mathbb Q\cap(1/(n+1),1/n)$ converge to an irrational of that interval as $k\to\infty$. Let
   $X=\mathbb Q\cup\{\infty\}$, where $U$ is open if $U\cap\mathbb Q$ is open in $\mathbb Q$ and, when
   $\infty\in U$, $U$ contains all but finitely many $s_{n,k}$ for each $n$. This is sequential with unique
   sequential limits, so `sequential-unique-sequential-limits-implies-closed-retracts` applies. Every
   neighbourhood of $0$ contains whole rows and so meets every neighbourhood of $\infty$. A nonempty open
   set contains a nonempty clopen subset of $\mathbb Q$ that is closed in $X$, so it lies in no compact set.
5. **Semiregular, core-compact, not locally compact.** Given a T0 space $Y$, add isolated points
   $Y\times\mathbb N$, with basic neighbourhoods $U\cup((U\times\mathbb N)\setminus F)$ for $U$ open in $Y$
   and $F$ finite. The result is semiregular and T0, contains $Y$ as a closed subspace, and is core-compact
   if $Y$ is. Take $Y$ to be `hofmann-lawson-space`. With $Y$ = `cofinite-reals` it should also give a
   semiregular strongly Choquet space that is not well-filtered.
6. **Nowhere locally compact, $k_1$, not $k_2$.** `cofinite-right-ray-omega-one-plus-one` times
   $\mathbb Q$. It is not $k_2$ by `product-k2-space-reflection`. For $k_1$, use compact neighbourhoods
   in the first factor and convergent sequences in the second.

Other leads, less developed:

* **Hausdorff, ω-Menger, not strategically Menger.** The set of `hurewicz-finite-power-real-example`
  should do, as all its finite powers are Menger. It has no space page.
* **`menger-non-sigma-compact-real-set-size-d`** has no recorded value for ω-Menger, Rothberger,
  ω-Rothberger, groupable ω-subcovers, Baire or nowhere locally compact. Replacing the set $A$ by
  $A\times\mathbb Q$ makes it nowhere locally compact and not Baire.
* **Sums.** ω-Menger, ω-Rothberger, groupable ω-subcovers, k-Lindelöf, k-Menger and k-Rothberger are not
  known here to pass to finite sums. An early estimate assuming that all six do had 2,602 realised
  candidates. The general statements may well fail. For the three k-properties a compact summand should be
  harmless, and for ω-Menger a σ-compact one. The rationals show that a σ-compact summand can destroy
  k-Menger.

## Order of work

1. Formalise the leads, starting with the missing values of `ordinal-threshold`, `menger-filter` and
   `paired-moore`, and rerun the search.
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
