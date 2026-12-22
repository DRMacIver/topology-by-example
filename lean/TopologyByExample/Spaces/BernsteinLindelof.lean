/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.SparseTwin023
import all TopologyByExample.Theorems.CoverGames

/-!
# A hereditarily separable strategic Rothberger extension of a Bernstein set

Add one point to a Bernstein subspace of the real line, taking neighbourhoods
of that point to have countable complement. Any uncountable set of original
points has a sequence converging in the line to a point outside the Bernstein
set. Every point of the extension has a neighbourhood eventually missed by
this sequence, so the uncountable set cannot be relatively compact.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.BernsteinLindelof

open BernsteinUncountableClosed CoverGames

/-- The Bernstein set together with an additional point. -/
inductive Space
  /-- A point of the Bernstein subspace. -/
  | pt (x : bern)
  /-- The added point. -/
  | tip

open Space

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (pt ⁻¹' U) ∧ (tip ∈ U → Uᶜ.Countable)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    rw [compl_inter]
    exact (hu.2 h.1).union (hv.2 h.2)
  isOpen_sUnion S hs := by
    refine ⟨?_, fun ⟨U, hu, hx⟩ ↦ ((hs U hu).2 hx).mono
      (compl_subset_compl.mpr (subset_sUnion_of_mem hu))⟩
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ (hs U hu).1

instance : HereditarilySeparableSpace Space := by
  refine ⟨fun S ↦ ?_⟩
  let f : (pt ⁻¹' S) → S := fun x ↦ ⟨pt x, x.prop⟩
  have hf : Continuous f :=
    ((show Continuous pt from continuous_def.mpr fun _ h ↦ h.1).comp
      continuous_subtypeVal).subtype_mk _
  have ht : {z : S | z.val = tip}.Subsingleton := fun _ ha _ hb ↦
    Subtype.ext ((show _ = tip from ha).trans (Eq.symm hb))
  apply isSeparable_univ_iff.mp
  apply (ht.countable.isSeparable.union (isSeparable_range hf)).mono
  rintro ⟨(x | _), hx⟩ _
  · exact Or.inr ⟨⟨x, hx⟩, rfl⟩
  exact Or.inl rfl

/-- Only countably many points remain after covering the additional point. -/
theorem strategic : Wins .point .one .history Space :=
  strategic_of_cocountable tip fun _ h ↦ h.2

private theorem eventually_missed {y : ℝ} (hy : y ∉ bern)
    {u : ℕ → bern} (ht : Tendsto (fun n ↦ (u n).val) atTop (𝓝 y)) (z : Space) :
    ∃ V : Set Space, IsOpen V ∧ z ∈ V ∧ ∀ᶠ n in atTop, pt (u n) ∉ V := by
  cases z with
  | tip =>
    let D := insert y (range fun n ↦ (u n).val)
    have hc : IsClosed D := ht.isCompact_insert_range.isClosed
    let V := (range fun n ↦ pt (u n))ᶜ
    have he : pt ⁻¹' V = Subtype.val ⁻¹' Dᶜ := by
      ext x
      have hn : x.val ≠ y := fun h ↦ hy (h ▸ x.prop)
      simp [V, D, hn, Subtype.val_inj]
    refine ⟨V, ⟨?_, fun _ ↦ by simpa [V] using countable_range (fun n ↦ pt (u n))⟩, by simp [V],
      Eventually.of_forall fun n h ↦ h (mem_range_self n)⟩
    rw [he]
    exact hc.isOpen_compl.preimage continuous_subtypeVal
  | pt x =>
    obtain ⟨A, B, ha, hb, hx, hm, hd⟩ := t2_separation
      (show x.val ≠ y from fun h ↦ hy (h ▸ x.prop))
    let V := pt '' (Subtype.val ⁻¹' A : Set bern)
    have hi : Function.Injective pt := fun _ _ h ↦ pt.inj h
    refine ⟨V, ⟨?_, fun h ↦ by simp [V] at h⟩, mem_image_of_mem _ hx, ?_⟩
    · unfold V
      rw [preimage_image_eq _ hi]
      exact ha.preimage continuous_subtypeVal
    filter_upwards [ht.eventually (hb.eventually_mem hm)] with n hn
    rintro ⟨w, hw, he⟩
    exact disjoint_left.mp hd (show (u n).val ∈ A from pt.inj he ▸ hw) hn

/-- Relatively compact pieces have countable trace on the original Bernstein set. -/
theorem not_sigmaRelative : ¬ SigmaRelative Space := by
  intro h
  obtain ⟨A, he, hs⟩ := h.out
  let B n := Subtype.val '' (pt ⁻¹' A n)
  have hc (i : ℕ) : (B i).Countable := by
    by_contra hn
    obtain ⟨y, hy, hym⟩ := meets_compl isClosed_closure
      (fun h ↦ hn (h.mono (subset_closure (s := B i))))
    obtain ⟨a, ha, ht⟩ := mem_closure_iff_seq_limit.mp hy
    choose u hu heq using ha
    have hlim : Tendsto (fun n ↦ (u n).val) atTop (𝓝 y) := by simpa [heq]
    choose V ho hm hv using eventually_missed hym hlim
    have hl : Legal .point (range V) := by
      refine ⟨⟨_, mem_range_self tip⟩, forall_mem_range.mpr ho, fun h ↦ (h rfl).elim, ?_⟩
      rintro _ ⟨z, rfl⟩
      exact ⟨V z, mem_range_self z, singleton_subset_iff.mpr (hm z)⟩
    obtain ⟨F, hf, hfin, hcov⟩ := hs i _ hl
    have hmiss : ∀ᶠ n in atTop, ∀ U ∈ F, pt (u n) ∉ U := by
      apply (eventually_all_finite hfin).mpr
      intro U hU
      obtain ⟨z, rfl⟩ := hf hU
      exact hv z
    obtain ⟨n, hnm⟩ := hmiss.exists
    obtain ⟨U, hU, hx⟩ := hcov (hu n)
    exact hnm U hU hx
  apply not_countable_bern
  apply (countable_iUnion hc).mono
  intro x hx
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp he (pt ⟨x, hx⟩)
  exact mem_iUnion.mpr ⟨n, ⟨x, hx⟩, hn, rfl⟩

end TopologyByExample.BernsteinLindelof
