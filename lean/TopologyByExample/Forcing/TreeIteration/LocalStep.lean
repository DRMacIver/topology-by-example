/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.LocalBranches

/-!
# Localizing at the least protected coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreeIterLocal

variable [TreeIteration.{u}]

variable {M : CTM.{u}} {β ξ p : ZFSet.{u}}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hξ : ξ ∈ aleph2In M.carrier} {ι : Type} [Finite ι]

/-- From a dense family of successful prefixes select an antichain, narrow it
in the last coordinate, and mix the successful continuations. -/
theorem step (hp : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P)
    (hdp : ξ ∈ dom p) (n : ℕ) (F : Finset ZFSet.{u})
    (hF : ∀ η ∈ F, η ∈ dom p ∧ η ∉ insert ξ ξ)
    (H : ι → ZFSet.{u}) (hH : ∀ i, H i ∈ M.carrier)
    (hd : (succPoset M hξ).IsDenseBelow (restrict p (insert ξ ξ))
      (colours fun i ↦ branches M hβ (succ_mem M hξ) n F p (H i))) :
    ∃ q, Protected M hβ n F p q ∧ TreeIterKeep M hξ (zfNat n) q p ∧
      ∃ f : Fin (TreeIteration.width.{u} n) → ι,
        IsPredenseBelow (csIterPoset M (TreeIteration.spec M) hβ) (colours (H ∘ f)) q := by
  let S := TreeIteration.spec M
  let P := csIterPoset M S hβ
  let R := succPoset M hξ
  let δ := insert ξ ξ
  have hδ := succ_mem M hξ
  let B (i) := branches M hβ hδ n F p (H i)
  have hB (i) : B i ∈ M.carrier :=
    branches_mem hδ hp n F (fun η h ↦ (hF η h).1) (hH i)
  have hmem {a i} (h : a ∈ B i) :
      a ∈ R.P ∧ ∃ v ∈ P.P, a = restrict v δ ∧ Protected M hβ n F p v ∧
        IsPredenseBelow P (H i) v := by
    unfold B branches at h
    exact ZFSet.mem_sep.mp h
  have hsub : colours B ⊆ R.P := by
    intro a h
    obtain ⟨i, hi⟩ := mem_colours.mp h
    exact (hmem hi).1
  have hpR := (csIter_le_restrict S hδ hβ (.refl hp)).mem_left
  have hξδ : ξ ∈ δ := ZFSet.mem_insert _ _
  have hdR : ξ ∈ dom (restrict p δ) := by
    rw [dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨hdp, hξδ⟩
  obtain ⟨A, hA, hAB, hmax⟩ := exists_max_antichain_in_subset R (colours_mem hB) hsub
  obtain ⟨hAM, ha⟩ := (mem_antichainsIn R).mp hA
  have hpred : IsPredenseBelow R A (restrict p δ) := by
    intro a h
    obtain ⟨b, hb, hba⟩ := hd a h.mem_left h
    obtain ⟨c, hc, w, hw, hwb, hwc⟩ := hmax b hb
    exact ⟨c, hc, w, hw, hwb.trans hba, hwc⟩
  have hda (a) (ha : a ∈ A) : ξ ∈ dom a := by
    obtain ⟨i, hi⟩ := mem_colours.mp (hAB ha)
    obtain ⟨_, v, -, rfl, hv, -⟩ := hmem hi
    have h := csIter_le_restrict S hδ hβ hv.1
    exact ((csIterPoset_le_iff S hδ).mp h).2.2.1 hdR
  let D (i) := A ∩ B i
  have hD (i) : D i ∈ M.carrier := TransitiveModel.inter_mem hAM (hB i)
  have hcov (a) (ha : a ∈ A) : ∃ i, a ∈ D i := by
    obtain ⟨i, hi⟩ := mem_colours.mp (hAB ha)
    exact ⟨i, ZFSet.mem_inter.mpr ⟨ha, hi⟩⟩
  obtain ⟨r, hr, hk, C, hC, hc, hCA, hCr, f, hCf⟩ :=
    narrow_successor (hξ := hξ) hpR hdR hAM ha hda hpred n D hD
      (fun _ _ h ↦ (ZFSet.mem_inter.mp h).1) hcov
  have hanti : R.IsAntichain C := ⟨fun _ h ↦ ha.1 (hCA h),
    fun a h b h' ↦ ha.2 a (hCA h) b (hCA h')⟩
  have hξβ := ((mem_csIterP S hβ).mp hp).2.2.1 hdp
  have hδβ : δ ⊆ β := by
    intro η hη
    rcases ZFSet.mem_insert_iff.mp hη with rfl | h
    · exact hξβ
    exact (csIter_isOrdinal S hβ).isTransitive _ hξβ h
  have hs : C ⊆ branches M hβ hδ n F p (colours (H ∘ f)) := by
    intro a h
    obtain ⟨j, hj⟩ := mem_colours.mp (hCf h)
    obtain ⟨ha, v, hv, he, hv', hpr⟩ := hmem (i := f j) (ZFSet.mem_inter.mp hj).2
    unfold branches
    refine ZFSet.mem_sep.mpr ⟨ha, v, hv, he, hv', fun w hw ↦ ?_⟩
    obtain ⟨b, hb, hwb⟩ := hpr w hw
    exact ⟨b, mem_colours.mpr ⟨j, hb⟩, hwb⟩
  obtain ⟨q, hq, hres, hpr⟩ := mix_branches hδβ hp hr n F hF
    (colours_mem fun j ↦ hH (f j)) hC hc hanti hCr hs
  refine ⟨q, hq, ?_, f, hpr⟩
  have hdq := ((csIterPoset_le_iff S hβ).mp hq.1).2.2.1 hdp
  rw [← hres] at hk
  have hξs : ξ ⊆ δ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  unfold TreeIterKeep at hk
  rw [restrict_restrict_of_subset hξs,
    apply_restrict ((mem_csIterP S hβ).mp hq.1.mem_left).2.1 hdq hξδ,
    apply_restrict ((mem_csIterP S hβ).mp hp).2.1 hdp hξδ] at hk
  exact hk

end TopologyByExample.Forcing.TreeIterLocal
