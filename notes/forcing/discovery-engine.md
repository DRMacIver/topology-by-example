# Forcing × Open-Problems Discovery Engine

Recorded 9 December 2026. This note documents the **Forcing × Open-Problems Discovery Engine**
(`src/topology_by_example/forcing_discovery.py`, `tools/forcing_discovery.py`), the newly bridged
set-theoretic axioms and joint forcing models under `lean/TopologyByExample/Axioms/Independence/`,
and the open-problem certificates discovered and verified in Lean 4 during its inaugural run.

**Update on 22 December.** The matrix now covers 28 models and 30 hypotheses.
Models 9a to 9e add ℵ₂ random reals to other library models. They are described in
[Which combinations of the thirteen properties occur?](universe-combinations.md#adding-many-random-reals)
Models A and B are the finite-support random iteration and the countable-support
Sacks iteration respectively. [GCH](../../lean/TopologyByExample/Axioms/Independence/DiamondStatGch.lean)
holds in Model 1. All the other models fail CH except 5a, where $2^{\mathfrak c}\ge\aleph_\omega$
also rules out GCH. The three other additions are
[the covering equation $\operatorname{cov}(\mathcal M)=\aleph_1$](../../lean/TopologyByExample/Axioms/Independence/MeagreCovering.lean),
[the uniformity equation $\operatorname{non}(\mathcal M)=\aleph_1$ and the existence
of a Luzin set](../../lean/TopologyByExample/Axioms/Independence/Cichon.lean).
At the same two powers and with a Souslin tree, the four combinations of the
category equations distinguish Models 2, 9, A and B. The
[joint certificates](../../lean/TopologyByExample/Axioms/Independence/TopologicalAlternatives.lean)
give the hypotheses for the [topological comparison](topological-extremes.md).

For example, these queries pick out A and B respectively.

```sh
uv run tools/forcing_discovery.py consistent '~meagre-covering-aleph-one' '~meagre-uniformity-aleph-one' binary-souslin-tree splitting-number-aleph-one continuum-power-aleph-one
uv run tools/forcing_discovery.py consistent dominating-number-aleph-one exists-luzin-set binary-souslin-tree continuum-power-aleph-one
```

[Miller reaping](../../lean/TopologyByExample/Forcing/Miller/Category.lean)
gives a cover by at most $\aleph_1$ nowhere dense trees. This decides the
covering number in Model 13 and excludes the Miller principles in Models
2, 3, 5b and A. The matrix still leaves the uniformity number undecided
for Model 13. The comparison gives the ordinary mathematical argument for
that entry. An unknown cell need not represent an open mathematical question.

The [comparison of topological implications](topological-extremes.md#what-the-existing-catalogue-favours)
uses `uv run tools/forcing_discovery.py compare`. Supply any two model numbers
to see witnesses in both directions. For example, `compare 12 1` compares PFA
and the constructible universe. In the JSON output, `left_to_right` lists
the implications supported on the left with a named counterexample on the
right. The report gives the known counterexamples for each implication.
It also groups them by example in a short cover. A collection of implications
with pairwise disjoint lists of witnesses gives a lower bound on the size
of a cover. When the bounds match, the grouping uses the fewest recorded
examples possible.

**Update on 19 December.** The live matrix adds the
[two-column principle with coding](../../content/axioms/cohen-two-columns.md)
to the companion's 22 columns. [The Cohen extension](../../content/theorems/cohen-two-columns-extension.md)
gives the positive entry for Model 2. The other entries in that column
remain unknown in the matrix. [Borel’s conjecture](../../content/axioms/borel-conjecture.md)
adds a further column, verified for [Model 11](../../content/theorems/borel-conjecture-laver.md).
All 24 columns have bridges, with 259 of 360 cells verified. The counts below
describe the inaugural run.

## 1. Architecture

The discovery engine cross-joins four live sources of truth in the repository:

1. **The 15-Model × 22-Axiom Forcing Matrix** from *Set Theory by Example* (`v0.5.0`,
   `lean/TopologyByExample/Forcing/`, 257 / 330 verified cells across 14 pure-ZFC countable
   transitive models plus Baumgartner's PFA model from a supercompact cardinal).
2. **Live Lean Faithfulness Bridges** scanned directly from
   `lean/TopologyByExample/Axioms/Independence/*.lean` (`ConsistentWithZFC`, `IndependentOfZFC`).
3. **The 4,830-Problem Formalised Catalogue** (`notes/open-problems-survey/catalogue.json`,
   `lean/TopologyByExample/OpenProblems/*.lean`, `data/open-problems/solutions/*.yaml`, and
   `OpenProblems/Conditional/*.lean`).
4. **The 598-Space / 2,005-Theorem Canonical Library** (`content/`, including all conditional
   spaces, independent-cell cases, and 30 conditional theorems).

### CLI Usage

```sh
uv run tools/forcing_discovery.py matrix             # current forcing matrix + live bridge status
uv run tools/forcing_discovery.py bridges            # rank unbridged forcing axioms by problem unlock impact
uv run tools/forcing_discovery.py consistent ~ch bounding-number-aleph-one ~dominating-number-aleph-one
uv run tools/forcing_discovery.py targets --category ready-split --limit 25
uv run tools/forcing_discovery.py targets --category bridge-blocked --limit 25
uv run tools/forcing_discovery.py missing-models     # rank forcing models not yet in Forcing/
uv run tools/forcing_discovery.py frontier-crossjoin # cross-join FrontierMined vs content/ & Forcing/
uv run tools/forcing_discovery.py problem TBE-OP-4521
```

## 2. Complete Faithfulness Bridge Coverage (10/22 → 22/22)

Running `forcing_discovery.py bridges` revealed that 12 of the 22 forcing axioms proved syntactically
consistent/independent in `Forcing/` lacked faithfulness bridges in `Axioms/Independence/`. Six new
Lean 4 bridge modules close **every** bridge gap, bringing live coverage to **22 / 22 (100%)** and
reducing the `bridge-blocked` target queue to **0**:

* **`lean/TopologyByExample/Axioms/Independence/CardinalCharacteristics.lean`**:
  Proves universe faithfulness (`Set.univ : Set ZFSet.{0}`) and packages `IndependentOfZFC`
  bundles for all six van Douwen equations:
  * `boundingNumberEqAleph1IndependentOfZFC` ($\mathfrak{b} = \aleph_1$);
  * `dominatingNumberEqAleph1IndependentOfZFC` ($\mathfrak{d} = \aleph_1$);
  * `splittingNumberEqAleph1IndependentOfZFC` ($\mathfrak{s} = \aleph_1$);
  * `towerNumberEqAleph1IndependentOfZFC` ($\mathfrak{t} = \aleph_1$);
  * `towerNumberEqContinuumIndependentOfZFC` ($\mathfrak{t} = \mathfrak{c}$);
  * `pseudoIntersectionNumberEqContinuumIndependentOfZFC` ($\mathfrak{p} = \mathfrak{c}$);
  together with four flagship joint consistency certificates:
  * `cohenAleph2VanDouwenConsistentWithZFC` (Model 2: $\mathfrak{c} = \aleph_2 \land \mathfrak{b} = \aleph_1 \land \mathfrak{s} = \aleph_1 \land \mathfrak{d} \ne \aleph_1$);
  * `randomAleph2VanDouwenConsistentWithZFC` (Model 9: $\mathfrak{c} = \aleph_2 \land \mathfrak{d} = \aleph_1 \land \mathfrak{b} = \aleph_1 \land \mathfrak{s} = \aleph_1 \land \mathfrak{t} = \aleph_1$);
  * `souslinPseudoIntersectionConsistentWithZFC` (Model 7a: $\mathsf{ST} \land \mathfrak{c} = \aleph_2 \land \mathfrak{p} = \mathfrak{c} \land \mathfrak{t} = \mathfrak{c} \land \mathfrak{b} \ne \aleph_1$);
  * `model7bNotSplittingAleph1AndNotPowerAleph1ConsistentWithZFC` (Model 7b: $\mathfrak{s} \ne \aleph_1 \land 2^{\aleph_1} \ne \mathfrak{c}$, separating $\mathfrak{t} = \aleph_1 < \mathfrak{s}$).

* **`lean/TopologyByExample/Axioms/Independence/NSVTower.lean`**:
  Constructs an explicit order isomorphism between `OrdinalCombinatorics.nsvPoset A C` and the
  forcing library's `Forcing.nsvPoset Set.univ ...`, proving
  `existsNSVTowerIn_univ_iff : ExistsNSVTowerIn Set.univ ↔ OrdinalCombinatorics.ExistsNSVTower`
  and packaging `existsNSVTowerIndependentOfZFC` (Model 6 vs Model 8) and
  `model6MAAndNSVConsistentWithZFC` (Model 6: $\mathsf{MA}(\aleph_1) \land \mathsf{NSV}$).

* **`lean/TopologyByExample/Axioms/Independence/DiamondStat.lean`**:
  Proves universe faithfulness for clubs, stationary sets, regular uncountable cardinals, and
  `DiamondStatIn Set.univ ↔ OrdinalCombinatorics.DiamondForStationarySystems`, plus the internal
  implication `diamondStatIn_implies_diamondIn`, packaging
  `diamondForStationarySystemsIndependentOfZFC` (Model 1 $L$ vs Model 2 Cohen).

* **`lean/TopologyByExample/Axioms/Independence/SigmaCentred.lean`**:
  Proves universe faithfulness for $\sigma$-centredness (`isSigmaCentredIn_univPosetOfPreorder`),
  `martinAxiomSigmaCentredIn_univ_iff`, and `existsSigmaCentredNSVTowerIn_univ_iff`, packaging
  `martinAxiomSigmaCentredIndependentOfZFC`, `existsSigmaCentredNSVTowerIndependentOfZFC`, and the
  joint bundles `model6bConsistentWithZFC` and `model7aConsistentWithZFC`.

* **`lean/TopologyByExample/Axioms/Independence/OCA.lean`**:
  Defines `SetTheory.OCAAleph1` (the exact $\aleph_1$-sized Baire-space restriction formalised by
  Model 8's `OCAAleph1In`, with `ocaAleph1_of_oca : OCA → OCAAleph1`), proves faithfulness
  `ocaAleph1In_univ_iff`, and packages `ocaAleph1IndependentOfZFC` and `model8ConsistentWithZFC`.

* **`lean/TopologyByExample/Axioms/Independence/PFA.lean`**:
  Defines `ConsistentRelativeToSupercompact` (making the supercompact ground-model assumption
  explicit), proves the full equivalence `isProperIn_univ_iff_isProper` between the elementary-submodel
  witness characterization of properness and the Baumgartner–Shelah properness game, and packages
  `pfaConsistentRelativeToSupercompact : ConsistentRelativeToSupercompact PFA` (Model 12) alongside
  `exists_ctm_not_pfa` (Model 1 $L$).

Live bridge coverage in `Axioms/Independence/` now stands at **22 / 22 forcing axioms**
(21 `IndependentOfZFC` + 1 `ConsistentRelativeToSupercompact`), with **0 `bridge-blocked` targets**.

## 3. Discovered and Lean-Verified Open-Problem Certificates

1. **`TBE-OP-2175` (`SelectionAndReals.RealConvergenceNumberEqualsTowerNumber`)** —
   `lean/TopologyByExample/OpenProblems/Resolved/TbeOp2175.lean`:
   * Tier B (score 82), Type A (ZFC), Blass (2003, Sec. 3, p. 13).
   * `realConvNumber_eq_splittingNumber` (ZFC): identifies the real-valued convergence cardinal
     with the splitting number $\mathfrak{s}$ (via indicator functions of a splitting family and
     rational Dedekind cuts for families of size $< \mathfrak{s}$).
   * `two_pow_aleph_one_eq_continuum_of_aleph_one_lt_towerNumber` (ZFC): proves the
     Rothberger / van Douwen binary-tree theorem $\aleph_1 < \mathfrak{t} \to 2^{\aleph_1} = \mathfrak{c}$.
   * `of_ch`: holds under $\mathsf{CH}$ (Model 1 $L$: $\mathfrak{s} = \mathfrak{t} = \aleph_1$).
   * `not_of_splittingNeAleph1_and_not_powerAleph1`: fails under $\mathfrak{s} \ne \aleph_1 \land 2^{\aleph_1} \ne \mathfrak{c}$
     (Model 7b: $2^{\aleph_1} \ne \mathfrak{c}$ forces $\mathfrak{t} = \aleph_1 \ne \mathfrak{s}$).
   * `split : SplitByConsistentHypotheses RealConvergenceNumberEqualsTowerNumber` certified by Models 1 and 7b.

2. **The finite-clique restriction of Martin’s axiom**
   (`lean/TopologyByExample/OpenProblems/Resolved/PorterWoodsMonkSetTheory.lean`).
   This was the earlier formulation of TBE-OP-3393. Todorčević’s question concerns reflection
   from a forcing extension, so the split below applies to the earlier principle.
   * `of_maAlephOne`: holds under $\mathsf{MA}(\aleph_1)$ (every ccc finite-clique poset is a
     nonempty ccc preorder under inclusion).
   * `not_of_ch`: fails under $\mathsf{CH}$ (the compatibility graph on $\mathbb{N} \times \mathrm{Bool}$
     realises Cohen forcing $\mathrm{Add}(\omega, 1)$ as a countable clique poset whose $\mathfrak{c} = \aleph_1$
     totality and anti-diagonal dense sets admit no generic filter).
   * `split : SplitByConsistentHypotheses FiniteCliqueForcingAxiom` certified by Models 4 and 1.

3. **`TBE-OP-4521` (`FrontierMined.ChFrontier01CccAndNotCountTightAndT5`)** —
   `lean/TopologyByExample/OpenProblems/Resolved/FrontierMinedCompactHausdorff.lean`:
   * Compact Hausdorff Frontier Triple #1 (ccc, completely normal, not countably tight — covering
     50 Compact Hausdorff study candidates).
   * `of_maAlephOne_and_nsv`: holds under $\mathsf{MA}(\aleph_1) \land \mathsf{NSV}$ via
     `NsvGammaNCompact.Space` (Model 6).
   * `not_of_not_powerAleph1EqContinuum` & `not_of_ch`: fails under $2^{\aleph_1} \ne \mathfrak{c}$
     and in particular under $\mathsf{CH}$ via
     `CompactHausdorff.not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight`
     (Model 1).
   * `split : SplitByConsistentHypotheses ChFrontier01CccAndNotCountTightAndT5` certified by Models
     6 and 1.

4. **`TBE-OP-4633` (`FrontierMined.PolytopeChStrictPicharLtTightnessCcc`)** —
   `lean/TopologyByExample/OpenProblems/Resolved/FrontierMinedCompactHausdorff.lean`,
   `data/open-problems/solutions/TBE-OP-4633.yaml`:
   * Tier C (score 74), Type A (ZFC) — **complete ZFC resolution** (`proved`, registered as
     `literature_resolution`).
   * Witnessed by $\beta\mathbb{N} = \mathrm{Ultrafilter}\,\mathbb{N}$: the countable dense set of
     isolated points `range pure` gives $c(\beta\mathbb{N}) \le \aleph_0$ and
     $\pi\chi(\beta\mathbb{N}) \le \aleph_0$, while `not_countablyTight_ultrafilter_nat` gives
     $\aleph_0 < t(\beta\mathbb{N})$.

*(Following `TopologyByExample.Forcing.Certificates.Basic`, all `SplitByConsistentHypotheses`
certificates honestly document that Lean-level implications from consistent hypotheses are not
syntactic ZFC derivations, and therefore do not claim `resolution: independent` in
`data/open-problems/solutions/`.)*

## 4. Next Highest-Leverage Targets Surfaced by the Engine

With **22 / 22** forcing axioms bridged and **0 `bridge-blocked` targets**, the remaining bottleneck
shifts from faithfulness bridges to new forcing models and deep topological implications:

* **Highest-demand forcing models not yet in the 15-model library** (from `missing-models`):
  1. Weakly/strongly compact & measurable large-cardinal extensions (47 hits, 4 Tier S, 17 Tier A).
  2. Cichoń diagram models separating $\mathrm{add}(\mathcal{N})$, $\mathrm{cov}(\mathcal{N})$,
     $\mathrm{non}(\mathcal{M})$, $\mathrm{cov}(\mathcal{M})$, $\mathrm{cof}(\mathcal{N})$
     (26 hits, 2 Tier S).
  3. Shelah's no-P-points / NCF model (11 hits) and Miller's no-Q-points model (3 hits, including
     Tier S `TBE-OP-0014`).
  4. Ultrafilter / MAD cardinal models separating $\mathfrak{u}, \mathfrak{i}, \mathfrak{a}, \mathfrak{r}$
     (Tier S `TBE-OP-0046` and `TBE-OP-0089`).
* **High-leverage topological theorems unlocking ready-split queues:**
  1. Balogh's theorem ($\mathsf{PFA} \to$ every compact Hausdorff countably tight space is
     sequential), which immediately splits `TBE-OP-1340`–`1343`, `TBE-OP-4832`, and `TBE-OP-4870`
     (relative to a supercompact cardinal) against `ConnectedFedorchukCompactum` under $\diamondsuit$.
  2. Full $\mathsf{OCA}$ (beyond $\mathsf{OCA}(\aleph_1)$): done, in Model 8a from ZFC and via $\mathsf{PFA} \to \mathsf{OCA}$.

---

This note was written by Antigravity (Google's AI model) and updated by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
