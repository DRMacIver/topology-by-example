# Forcing × Open-Problems Discovery Engine

Recorded 9 December 2026. This note documents the **Forcing × Open-Problems Discovery Engine**
(`src/topology_by_example/forcing_discovery.py`, `tools/forcing_discovery.py`), the newly bridged
set-theoretic axioms and joint forcing models under `lean/TopologyByExample/Axioms/Independence/`,
and the open-problem certificates discovered and verified in Lean 4 during its inaugural run.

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
uv run tools/forcing_discovery.py matrix             # 15x22 forcing matrix + live bridge status
uv run tools/forcing_discovery.py bridges            # rank unbridged forcing axioms by problem unlock impact
uv run tools/forcing_discovery.py consistent ~ch bounding-number-aleph-one ~dominating-number-aleph-one
uv run tools/forcing_discovery.py targets --category ready-split --limit 25
uv run tools/forcing_discovery.py targets --category bridge-blocked --limit 25
uv run tools/forcing_discovery.py missing-models     # rank forcing models not yet in Forcing/
uv run tools/forcing_discovery.py frontier-crossjoin # cross-join FrontierMined vs content/ & Forcing/
uv run tools/forcing_discovery.py problem TBE-OP-4521
```

## 2. Newly Bridged Forcing Axioms & Joint Models (10/22 → 17/22)

Running `forcing_discovery.py bridges` immediately revealed that all six van Douwen cardinal
characteristics proved syntactically independent in `Forcing/` lacked faithfulness bridges in
`Axioms/Independence/`, blocking over 840 weighted points of Tier S–C open problems, while
`ExistsNSVTower` blocked Model 6's Compact Hausdorff splits.

Two new Lean 4 bridge modules close all seven of these gaps:

* **`lean/TopologyByExample/Axioms/Independence/CardinalCharacteristics.lean`**:
  Proves universe faithfulness (`Set.univ : Set ZFSet.{0}`) and packages `IndependentOfZFC`
  bundles for all six van Douwen equations:
  * `boundingNumberEqAleph1IndependentOfZFC` ($\mathfrak{b} = \aleph_1$);
  * `dominatingNumberEqAleph1IndependentOfZFC` ($\mathfrak{d} = \aleph_1$);
  * `splittingNumberEqAleph1IndependentOfZFC` ($\mathfrak{s} = \aleph_1$);
  * `towerNumberEqAleph1IndependentOfZFC` ($\mathfrak{t} = \aleph_1$);
  * `towerNumberEqContinuumIndependentOfZFC` ($\mathfrak{t} = \mathfrak{c}$);
  * `pseudoIntersectionNumberEqContinuumIndependentOfZFC` ($\mathfrak{p} = \mathfrak{c}$);
  together with three flagship joint consistency certificates:
  * `cohenAleph2VanDouwenConsistentWithZFC` (Model 2: $\mathfrak{c} = \aleph_2 \land \mathfrak{b} = \aleph_1 \land \mathfrak{s} = \aleph_1 \land \mathfrak{d} \ne \aleph_1$);
  * `randomAleph2VanDouwenConsistentWithZFC` (Model 9: $\mathfrak{c} = \aleph_2 \land \mathfrak{d} = \aleph_1 \land \mathfrak{b} = \aleph_1 \land \mathfrak{s} = \aleph_1 \land \mathfrak{t} = \aleph_1$);
  * `souslinPseudoIntersectionConsistentWithZFC` (Model 7a: $\mathsf{ST} \land \mathfrak{c} = \aleph_2 \land \mathfrak{p} = \mathfrak{c} \land \mathfrak{t} = \mathfrak{c} \land \mathfrak{b} \ne \aleph_1$).

* **`lean/TopologyByExample/Axioms/Independence/NSVTower.lean`**:
  Constructs an explicit order isomorphism between `OrdinalCombinatorics.nsvPoset A C` and the
  forcing library's `Forcing.nsvPoset Set.univ ...`, proving
  `existsNSVTowerIn_univ_iff : ExistsNSVTowerIn Set.univ ↔ OrdinalCombinatorics.ExistsNSVTower`
  and packaging:
  * `existsNSVTowerIndependentOfZFC` (Model 6 vs Model 8);
  * `model6MAAndNSVConsistentWithZFC` (Model 6: $\mathsf{MA}(\aleph_1) \land \mathsf{NSV}$).

Live bridge coverage in `Axioms/Independence/` now stands at **17 / 22 forcing axioms**.

## 3. Discovered and Lean-Verified Open-Problem Certificates

1. **`TBE-OP-3393` (`PorterWoodsMonkSetTheory.RamseyForcingAxiomConsistent`)** —
   `lean/TopologyByExample/OpenProblems/Solutions/TbeOp3393.lean`:
   * Tier B (score 80), Type C (Consistency), Todorčević (*Partition Problems in Topology*, Ch. 7,
     p. 73).
   * `of_maAlephOne`: holds under $\mathsf{MA}(\aleph_1)$ (every ccc finite-clique poset is a
     nonempty ccc preorder under inclusion).
   * `not_of_ch`: fails under $\mathsf{CH}$ (the compatibility graph on $\mathbb{N} \times \mathrm{Bool}$
     realises Cohen forcing $\mathrm{Add}(\omega, 1)$ as a countable clique poset whose $\mathfrak{c} = \aleph_1$
     totality and anti-diagonal dense sets admit no generic filter).
   * `split : SplitByConsistentHypotheses RamseyForcingAxiomConsistent` certified by Models 4 and 1.

2. **`TBE-OP-4521` (`FrontierMined.ChFrontier01CccAndNotCountTightAndT5`)** —
   `lean/TopologyByExample/OpenProblems/Solutions/TbeOp4521.lean`:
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

*(Following `TopologyByExample.Forcing.Bridge.Basic`, both `SplitByConsistentHypotheses`
certificates honestly document that Lean-level implications from consistent hypotheses are not
syntactic ZFC derivations, and therefore do not claim `resolution: independent` in
`data/open-problems/solutions/`.)*

## 4. Next Highest-Leverage Targets Surfaced by the Engine

* **Remaining 5 unbridged forcing axioms** (ranked by catalogue demand):
  1. `pfa` (61 unsolved hits, 6 Tier S, 31 Tier A — requires relative consistency from a
     supercompact cardinal via Model 12).
  2. `diamond-for-stationary-systems` (25 hits — unlocks Lean-level certification of the
     Corson/Eberlein `TBE-OP-4813` and `TBE-OP-4840` obstructions in $L$).
  3. `oca` (12 hits — note `OCAAleph1In` is $\mathsf{OCA}(\aleph_1)$ on subspaces of $\omega^\omega$
     of size $\le \aleph_1$, strictly weaker than full `SetTheory.OCA` on arbitrary separable metric
     spaces; bridging full $\mathsf{OCA}$ requires lifting Model 8 or defining `SetTheory.OCAAleph1`).
  4. `martins-axiom-sigma-centred` and `sigma-centred-nsv-tower` (unlock Model 6b / 7a certificates).
* **Highest-demand forcing models not yet in the 15-model library** (from `missing-models`):
  1. Weakly/strongly compact & measurable large-cardinal extensions (47 hits, 4 Tier S, 17 Tier A).
  2. Cichoń diagram models separating $\mathrm{add}(\mathcal{N})$, $\mathrm{cov}(\mathcal{N})$,
     $\mathrm{non}(\mathcal{M})$, $\mathrm{cov}(\mathcal{M})$, $\mathrm{cof}(\mathcal{N})$
     (26 hits, 2 Tier S).
  3. Shelah's no-P-points / NCF model (11 hits) and Miller's no-Q-points model (3 hits, including
     Tier S `TBE-OP-0014`).
  4. Ultrafilter / MAD cardinal models separating $\mathfrak{u}, \mathfrak{i}, \mathfrak{a}, \mathfrak{r}$
     (Tier S `TBE-OP-0046` and `TBE-OP-0089`).

---

This note was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
