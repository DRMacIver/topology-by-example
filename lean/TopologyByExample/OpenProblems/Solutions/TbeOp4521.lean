/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.NSVTower
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions

/-!
# TBE-OP-4521: compact Hausdorff ccc completely normal spaces of uncountable tightness

TBE-OP-4521 (`ChFrontier01CccAndNotCountTightAndT5`, Compact Hausdorff Study minimal unresolved
size-3 triple #1) asks whether there exists a compact Hausdorff, completely normal (`T₅`) space
satisfying the countable chain condition whose tightness is uncountable.

The answer depends on set theory, and this file packages a `SplitByConsistentHypotheses`
certificate backed by Model 6 (`MA(ℵ₁) + NSV`) and Model 1 (`L` / `CH`):

* **Positive under `MA(ℵ₁) ∧ ExistsNSVTower` (`of_maAlephOne_and_nsv`):** the Nyikos–Soukup–
  Veličković one-point compactification `NsvGammaNCompact.Space` is compact Hausdorff, separable
  (hence ccc), completely normal, and not countably tight.
* **Negative under `¬ (2^{ℵ₁} = 𝔠)`, in particular under `CH` (`not_of_ch`):** by Šapirovskiĭ's
  regular-open bound and Arhangel'skiĭ's free-sequence theorem
  (`CompactHausdorff.not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight`),
  every compact Hausdorff ccc completely normal space is countably tight whenever `2^{ℵ₁} ≠ 𝔠`.
* Both hypotheses are certified consistent with ZFC as closed first-order sentences faithful at the
  ambient universe `ZFSet.{0}` (`model6MAAndNSVConsistentWithZFC` and `chIndependentOfZFC`).

As for every `SplitByConsistentHypotheses` bundle, this certifies that the statement follows in
Lean from one ZFC-consistent hypothesis and fails under another; it is not a proof that a
set-theoretic sentence expressing the statement is independent of ZFC (see
`TopologyByExample.Forcing.Bridge.Basic`).

## Main results

* `of_maAlephOne_and_nsv`:
  `MartinsAxiomKappa (Cardinal.aleph 1) ∧ OrdinalCombinatorics.ExistsNSVTower →
    ChFrontier01CccAndNotCountTightAndT5`.
* `not_of_not_powerAleph1EqContinuum` and `not_of_ch`.
* `split`: `SplitByConsistentHypotheses ChFrontier01CccAndNotCountTightAndT5`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4521

open Cardinal TopologyByExample.Forcing TopologyByExample.SetTheory
open TopologyByExample.OrdinalCombinatorics TopologyByExample.OpenProblems.FrontierMined

/-- Under `MA(ℵ₁) ∧ ExistsNSVTower`, the NSV compactification `NsvGammaNCompact.Space` is compact
Hausdorff, separable (hence ccc), completely normal, and not countably tight. -/
theorem of_maAlephOne_and_nsv
    (h : MartinsAxiomKappa (Cardinal.aleph 1) ∧ ExistsNSVTower) :
    ChFrontier01CccAndNotCountTightAndT5 := by
  let X := NsvGammaNCompact.Space h.1 h.2
  have : CompactSpace X := NsvGammaNCompact.compactSpace h.1 h.2
  have : T2Space X := NsvGammaNCompact.t2Space h.1 h.2
  have : TopologicalSpace.SeparableSpace X := NsvGammaNCompact.separableSpace h.1 h.2
  have : CompletelyNormalSpace X := NsvGammaNCompact.completelyNormalSpace h.1 h.2
  refine ⟨X, inferInstance, inferInstance, inferInstance, ?_,
    NsvGammaNCompact.not_countablyTightSpace h.1 h.2, inferInstance⟩
  intro S hS hdisj
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense X
  have hpick : ∀ s : S, ∃ d ∈ D, d ∈ s.val := fun s => by
    obtain ⟨hopen, hne⟩ := hS s.val s.property
    obtain ⟨d, hds, hdD⟩ := hDdense.inter_open_nonempty s.val hopen hne
    exact ⟨d, hdD, hds⟩
  let f : S → D := fun s => ⟨(hpick s).choose, (hpick s).choose_spec.1⟩
  have hf : Function.Injective f := by
    intro s₁ s₂ hEq
    by_contra hne
    have hdis := hdisj s₁.property s₂.property (fun h => hne (Subtype.ext h))
    have h1 : (f s₁).val ∈ s₁.val := (hpick s₁).choose_spec.2
    have h2 : (f s₂).val ∈ s₂.val := (hpick s₂).choose_spec.2
    rw [← hEq] at h2
    exact Set.disjoint_left.mp hdis h1 h2
  have : Countable D := hDcnt.to_subtype
  exact Set.countable_coe_iff.mp hf.countable

/-- Under `2^{ℵ₁} ≠ 𝔠`, every compact Hausdorff ccc completely normal space is countably tight, so
TBE-OP-4521 fails. -/
theorem not_of_not_powerAleph1EqContinuum
    (h : ¬ (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    ¬ ChFrontier01CccAndNotCountTightAndT5 := by
  rintro ⟨X, _, _, _, hccc, hnt, _⟩
  exact hnt
    (CompactHausdorff.not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight
      hccc h)

/-- Under `CH`, `2^{ℵ₁} > ℵ₁ = 𝔠`, so TBE-OP-4521 fails. -/
theorem not_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ ChFrontier01CccAndNotCountTightAndT5 := by
  refine not_of_not_powerAleph1EqContinuum fun heq => ?_
  have hlt : Cardinal.aleph 1 < (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) :=
    Cardinal.cantor (Cardinal.aleph 1)
  rw [heq, hCH] at hlt
  exact lt_irrefl _ hlt

/-- TBE-OP-4521 (`ChFrontier01CccAndNotCountTightAndT5`) holds under `MA(ℵ₁) ∧ ExistsNSVTower`
(certified by Model 6) and fails under `CH` (certified by Model 1). This is not a proof that a
set-theoretic sentence expressing the statement is independent of ZFC, nor that Lean leaves it
undecided. -/
def split : SplitByConsistentHypotheses ChFrontier01CccAndNotCountTightAndT5 where
  pos := MartinsAxiomKappa (Cardinal.aleph 1) ∧ ExistsNSVTower
  neg := Cardinal.continuum.{0} = Cardinal.aleph 1
  posConsistent := model6MAAndNSVConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos := of_maAlephOne_and_nsv
  not_of_neg := not_of_ch

end TopologyByExample.OpenProblems.Solutions.TbeOp4521
