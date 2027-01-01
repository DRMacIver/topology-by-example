/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFibres.Tips
public import TopologyByExample.Theorems.AlphaQuotients.CountableTips
import all TopologyByExample.Theorems.AlphaThreeCriterion
import all TopologyByExample.Theorems.AlphaMoving.Quotients
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Spaces.PsiPartitions

/-!
# The five moving properties on compactified Ψ-spaces

All five reduce to the same deletion test on countable subfamilies.
If arbitrary deletions are allowed, one gets the same property on
all proper images without any condition on the fibres. For the
last three properties these two tests coincide.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology OnePoint

namespace TopologyByExample.Alpha

universe u

/-- Quantify over all proper surjections, dropping the first countability
condition on the fibres in `ProperImages`. -/
def AllProperImages (k : Kind) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type u) [TopologicalSpace Y] (f : X → Y), IsProperMap f → Surjective f → Space k Y

theorem AllProperImages.first {X : Type u} [TopologicalSpace X] {k : Kind}
    (h : AllProperImages k X) : ProperImages k X :=
  fun Y _ f hp ↦ h Y f hp.proper hp.onto

end TopologyByExample.Alpha

namespace TopologyByExample.PsiPartitions.Data

open Alpha

variable {I : Type} (A : Data I) {k : Kind}

/-- Countably many tips suffice, at all five levels, both for moving
limits and for all proper maps with first-countable fibres. -/
theorem tip_profile (k : Kind) :
    [Motion.Level A.compactum k, SequenceQuotients k A.compactum, ProperImages k A.compactum,
      ∀ S : Set I, S.Countable → Alpha.Space k (OnePoint (PsiSpace (A.trace '' Sᶜ)))].TFAE := by
  have : T2Space A.Space := A.t2Space
  have hm := Motion.height (third_derivative_empty A) k
  tfae_have 1 → 3 := (hm.out 1 3).mp
  tfae_have 2 → 1 := (hm.out 2 1).mp
  tfae_have 3 → 4 := by
    intro h S hs
    obtain ⟨q, hp⟩ := Psi.firstFibres A.almostDisjoint (image_subset_range A.trace Sᶜ)
      ((hs.image A.trace).mono (by
        rintro _ ⟨⟨i, rfl⟩, hn⟩
        exact mem_image_of_mem _ (by_contra fun hi ↦ hn (mem_image_of_mem _ hi))))
    exact h _ q hp
  tfae_have 4 → 2 := by
    intro h x z hz
    let q := Collapse.mk (insert x (range z))
    have hp := FirstFibres.collapse hz
    have hc := hp.proper.continuous
    have hd := hp.proper.isClosedMap
    have hk := hp.proper.isCompact_preimage (isCompact_singleton (x := q x))
    by_cases he : q ∞ = q x
    · refine A.at_infty hc hd hp.onto hk he (h _ ?_)
      refine Countable.preimage ?_ A.compactTip_injective
      rw [collapse_fibre (mem_insert _ _)]
      exact (countable_range _).insert _
    exact A.off_infty hc hd hp.onto hk he _
  tfae_finish

/-- Allow arbitrary deletions exactly when allowing arbitrary compact
fibres. No countability restriction on either side. -/
theorem allProper_iff_deletions :
    AllProperImages k A.compactum ↔
      ∀ S : Set I, Alpha.Space k (OnePoint (PsiSpace (A.trace '' Sᶜ))) := by
  constructor
  · intro h S
    obtain ⟨q, hp, hq, -⟩ := A.deletion S
    exact h _ _ hp hq
  intro h Y _ q hp hq
  constructor
  intro y
  have hk := hp.isCompact_preimage (isCompact_singleton (x := y))
  by_cases he : q ∞ = y
  · exact A.at_infty hp.continuous hp.isClosedMap hq hk he (h _)
  exact A.off_infty hp.continuous hp.isClosedMap hq hk he _

/-- An equivalent form indexed directly by subfamilies of the range. -/
theorem allProper_iff_subfamily :
    AllProperImages k A.compactum ↔
      ∀ B ⊆ range A.trace, Alpha.Space k (OnePoint (PsiSpace B)) := by
  rw [A.allProper_iff_deletions]
  refine ⟨fun h B hb ↦ ?_, fun h _ ↦ h _ (image_subset_range _ _)⟩
  have he := h (A.trace ⁻¹' B)ᶜ
  rwa [compl_compl, image_preimage_eq_of_subset hb] at he

/-- At the last three levels countable deletions control every deletion. -/
theorem moving_iff_allProper (hk : k = .two ∨ k = .three ∨ k = .four) :
    Motion.Level A.compactum k ↔ AllProperImages k A.compactum := by
  refine ⟨fun h ↦ A.allProper_iff_deletions.mpr fun S ↦ ?_,
    fun h ↦ ((A.tip_profile k).out 3 1).mp h.first⟩
  have ht : ∀ S : Set I, S.Countable → Alpha.Space k (OnePoint (PsiSpace (A.trace '' Sᶜ))) :=
    ((A.tip_profile k).out 1 4).mp h
  exact A.alpha_delete_of_countable_parts hk fun D _ ↦ ht D

/-- At the top the countable condition detects pseudonormality
of the puncture, in addition to the original selection property. -/
theorem moving_one_iff :
    Motion.Level A.compactum .one ↔ Alpha.Space .one A.compactum ∧ PseudonormalSpace A.Space :=
  ((A.tip_profile .one).out 1 4).trans A.one_all_deletions_iff

/-- At the bottom the moving condition is exactly the Fréchet property. -/
theorem moving_four_iff :
    Motion.Level A.compactum .four ↔ FrechetUrysohnSpace A.compactum :=
  (A.moving_iff_allProper (.inr (.inr rfl))).trans
    (A.allProper_iff_subfamily.trans (Psi.frechet_iff_subfamily A.almostDisjoint).symm)

end TopologyByExample.PsiPartitions.Data
